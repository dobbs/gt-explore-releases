Class {
	#name : 'GhAssets',
	#superclass : 'GhGroup',
	#category : 'GtExploreReleases-Model',
	#package : 'GtExploreReleases',
	#tag : 'Model'
}

{ #category : 'accessing' }
GhAssets >> items [
	^ rawData collect: [ :each | GhAsset new rawData: each ]
]
