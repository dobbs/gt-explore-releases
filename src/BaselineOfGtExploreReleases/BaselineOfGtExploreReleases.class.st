Class {
	#name : 'BaselineOfGtExploreReleases',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfGtExploreReleases',
	#package : 'BaselineOfGtExploreReleases'
}

{ #category : 'loading' }
BaselineOfGtExploreReleases class >> loadLepiter [
	IceRepository registry  
		detect: [ :aRepository |
			aRepository name = 'gt-explore-releases' ]
		ifFound: [ :aRepository | 
			| defaultDatabase currentProperties |
			defaultDatabase := LeDatabasesRegistry defaultLogicalDatabase.
			currentProperties := defaultDatabase properties.
			currentProperties addRegisteredDirectory: aRepository repositoryDirectory / 'lepiter'.
			defaultDatabase reload ]
		ifNone: [
			self inform: 'Repository not found.' ]
]

{ #category : 'baseline' }
BaselineOfGtExploreReleases >> baseline: spec [
	<baseline>
		^ spec for: #common do: [
			spec package: 'GtExploreReleases'
		]
]
