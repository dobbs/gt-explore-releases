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

{ #category : 'as yet unclassified' }
ErInstallation >> gtReposFor: aView [
	<gtView>
	^ aView forward
		title: 'Repos';
		priority: 20;
		object: [ self repos ];
		view: #gtTreeFor:context:
]

{ #category : 'as yet unclassified' }
ErInstallation >> gtTreeFor: aView [
	<gtView>
	^ aView forward
		title: 'Tree';
		priority: 10;
		object: [ self location	gtChildren ];
		view: #gtTreeFor:context:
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
	^ (self location / 'pharo-local/iceberg')
		gtChildren	flatCollect: [:organization | organization gtChildren]
]
