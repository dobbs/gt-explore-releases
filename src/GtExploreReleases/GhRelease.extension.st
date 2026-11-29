Extension { #name : 'GhRelease' }

{ #category : '*GtExploreReleases' }
GhRelease >> gtInstalledFor: aView [
	<gtView>
	self isInstalled
		ifTrue: [
"			^ aView 
			(FileLocator	home / 'workspace' / 'gt' / 'releases' / self tagName) asFileReference
"
		]
		ifFalse: [^ aView	empty]

]

{ #category : '*GtExploreReleases' }
GhRelease >> isInstalled [
	^ (FileLocator	home / 'workspace' / 'gt' / 'releases' / self tagName) exists

]
