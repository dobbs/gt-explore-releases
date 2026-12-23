Class {
	#name : 'ExploreReleasesExamples',
	#superclass : 'Object',
	#category : 'GtExploreReleases-Examples',
	#package : 'GtExploreReleases',
	#tag : 'Examples'
}

{ #category : 'accessing' }
ExploreReleasesExamples >> availableReleases [
	|json|
	json := ZnClient new get: 'https://api.github.com/repos/feenkcom/gtoolkit/releases'.
	^ GhReleases new rawData: (STONJSON fromString: json).
]

{ #category : 'accessing' }
ExploreReleasesExamples >> installedReleases [
	^ (FileLocator	home / 'workspace' / 'gt' / 'releases') asFileReference
				gtChildren reversed
					reject: [:filename | (filename basename at: 1) = $.]
]

{ #category : 'accessing' }
ExploreReleasesExamples >> latestAssets [
	^ self availableReleases first assets
]

{ #category : 'accessing' }
ExploreReleasesExamples >> latestDownloadForAppleSilicon [
	^ (self latestAssets
		select: [ :its | (its name includesSubstring: 'MacOS-aarch64') & (its name endsWith: '.zip') ]) first
]
