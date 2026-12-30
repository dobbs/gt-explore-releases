Class {
	#name : 'ExploreReleasesExamples',
	#superclass : 'Object',
	#category : 'GtExploreReleases-Examples',
	#package : 'GtExploreReleases',
	#tag : 'Examples'
}

{ #category : 'accessing' }
ExploreReleasesExamples >> availableReleases [
	<gtExample>
	<noTest>
	|json|
	json := ZnClient new get: 'https://api.github.com/repos/feenkcom/gtoolkit/releases'.
	^ GhReleases new rawData: (STONJSON fromString: json).
]

{ #category : 'accessing' }
ExploreReleasesExamples >> fileOutsFolder [
	^ (FileLocator	localDirectory / 'iceberg/dobbs/gt-explore-releases/file-outs') ensureCreateDirectory
]

{ #category : 'accessing' }
ExploreReleasesExamples >> installedReleases [
	<gtExample>
	<noTest>
	^ ErInstallations for: FileLocator home / 'workspace' / 'gt'
]

{ #category : 'accessing' }
ExploreReleasesExamples >> latestAssets [
	<gtExample>
	<noTest>
	^ self availableReleases first assets
]

{ #category : 'accessing' }
ExploreReleasesExamples >> latestDownloadForAppleSilicon [
	<gtExample>
	<noTest>
	^ (self latestAssets
		select: [ :its | (its name includesSubstring: 'MacOS-aarch64') & (its name endsWith: '.zip') ]) first
]

{ #category : 'accessing' }
ExploreReleasesExamples >> runningReleases [
	<gtExample>
	<noTest>
	^ ((LibC resultOfCommand: 'ps aux') lines)
		select: [:line | line includesSubstring: 'GlamorousToolkit.app' ]
		thenCollect: [:line | 
	  	'/([^/]+)/GlamorousToolkit.app/' asRegex	search: line; subexpression: 2
		]
]
