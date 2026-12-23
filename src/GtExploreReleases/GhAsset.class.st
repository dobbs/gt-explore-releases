Class {
	#name : 'GhAsset',
	#superclass : 'GhEntity',
	#category : 'GtExploreReleases-Model',
	#package : 'GtExploreReleases',
	#tag : 'Model'
}

{ #category : 'accessing' }
GhAsset >> digest [
	^ self rawData at: 'digest'
]

{ #category : 'accessing' }
GhAsset >> downloadUrl [
	^ self rawData at: 'browser_download_url'
]

{ #category : 'views' }
GhAsset >> gtDownloadFor: anAction [
	<gtAction>
	| downloads releases zipLocation releaseLocation |
	downloads := FileLocator home / 'workspace/gt/downloads'.
	releases := FileLocator home / 'workspace/gt/releases'.
	zipLocation := downloads / self name.
	releaseLocation := releases / self releaseName.

	releaseLocation isDirectory
		ifTrue: [
			^ anAction button
				icon: BrGlamorousVectorIcons	folder;
				tooltip: 'Open folder';
				action: [ :aButton | 
					aButton phlow spawnObject: releaseLocation
				]
		]
		ifFalse: [
			^ anAction button
				icon: BrGlamorousVectorIcons savetodisk;
				tooltip: 'Download';
				action: [ :aButton | 
					| verify checksum |
					zipLocation exists
						ifFalse: [ ZnClient new
								maximumLineLength: 8192;
								url: self downloadUrl;
								downloadTo: downloads ].
					verify := (GtExternalProcessBuilder new
							command: 'shasum';
							args: {'-a' . '256' . zipLocation fullName};
							output) stdoutString.
					checksum := (self digest substrings: #($:)) last.
					(verify includesSubstring: checksum)
						ifTrue: [
						  "An earlier revision used ZipArchive here instead of an external process.
						   MacOS refused to run that application. Not sure why that approach fails
						   but this approach works."
							(GtExternalProcessBuilder new
								command: 'unzip';
								args: {zipLocation fullName . '-d' . releaseLocation fullName };
								output) stdoutString.
							aButton phlow spawnObject: releaseLocation
						]
				]
		]
]

{ #category : 'accessing' }
GhAsset >> name [
	^ self rawData	at: 'name'
]

{ #category : 'as yet unclassified' }
GhAsset >> printOn: aStream [
	aStream	nextPutAll: self name
]

{ #category : 'accessing' }
GhAsset >> releaseName [
  |url|
  url := self downloadUrl.
  ^ ((url substrings: #($/)) last: 2) first
]
