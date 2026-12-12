Extension { #name : 'GhRelease' }

{ #category : '*GtExploreReleases' }
GhRelease >> assets [
	^ ((self rawData at: 'assets') groupsOf: 2)
		collect: [ :pair | pair at: 1]
]

{ #category : '*GtExploreReleases' }
GhRelease >> gtAssetsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Assets';
		items: [ self assets];
		column: 'Name' text: [:dict| dict at: 'name']
		
]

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

{ #category : '*GtExploreReleases' }
GhRelease >> printOn: aStream [
	aStream	nextPutAll: self tagName
]
