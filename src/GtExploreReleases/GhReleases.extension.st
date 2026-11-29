Extension { #name : 'GhReleases' }

{ #category : '*GtExploreReleases' }
GhReleases >> gtInstalledFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Installed';
		priority: 0;
		items: [
			(FileLocator	home / 'workspace' / 'gt' / 'releases') asFileReference
				gtChildren reversed
					reject: [:filename | (filename basename at: 1) = $.]
			];
		column: 'Release' text: [:eachItem | eachItem gtDisplayText]
	
]

{ #category : '*GtExploreReleases' }
GhReleases >> gtReleasesFor: aView [
	<gtView>
	^ aView columnedList
	title: 'Releases';
	items: [ self	items ];
	priority: 0;
	column: 'Release' text: #tagName;
	column: 'Created at' text: #createdAt;
	column: 'Published at' text: #publishedAt;
	column: 'Installed?' text: [:item |
		item isInstalled
			ifTrue: [ 'yes' ]
			ifFalse: [ '' ]
	]
]
