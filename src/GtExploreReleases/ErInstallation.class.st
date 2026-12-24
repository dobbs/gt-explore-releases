Class {
	#name : 'ErInstallation',
	#superclass : 'Object',
	#instVars : [
		'location'
	],
	#category : 'GtExploreReleases-Model',
	#package : 'GtExploreReleases',
	#tag : 'Model'
}

{ #category : 'instance creation' }
ErInstallation class >> for: aLocation [ 
	^ self new
		location: aLocation;
		yourself
]

{ #category : 'views' }
ErInstallation >> gtReposFor: aView [
	<gtView>
	^ aView forward
		title: 'Repos';
		priority: 20;
		object: [ self repos ];
		view: #gtTreeFor:context:
]

{ #category : 'views' }
ErInstallation >> gtTreeFor: aView [
	<gtView>
	^ aView forward
		title: 'Tree';
		priority: 10;
		object: [ self location ];
		view: #gtTreeFor:
]

{ #category : 'accessing' }
ErInstallation >> location [
	^ location
]

{ #category : 'accessing' }
ErInstallation >> location: anObject [
	location := anObject
]

{ #category : 'printing' }
ErInstallation >> printOn: aStream [
	aStream nextPutAll: (self location basename)
]

{ #category : 'accessing' }
ErInstallation >> repos [
	^ ((self location / 'pharo-local/iceberg')
		gtChildren	flatCollect: [:organization | organization gtChildren])
		collect: [:aLocation | PureGitRepository on: aLocation]
]
