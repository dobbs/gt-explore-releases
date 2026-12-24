Class {
	#name : 'ErInstallations',
	#superclass : 'Object',
	#instVars : [
		'location'
	],
	#category : 'GtExploreReleases-Model',
	#package : 'GtExploreReleases',
	#tag : 'Model'
}

{ #category : 'instance creation' }
ErInstallations class >> for: aLocation [ 
	^ self new
		location: aLocation;
		yourself
]

{ #category : 'accessing' }
ErInstallations >> downloads [
	^ self location / 'downloads'
]

{ #category : 'views' }
ErInstallations >> gtInstalledFor: aView [
	<gtView>
	^ aView forward
		title: 'Installed';
		object: [ self releases ];
		view: #gtTreeFor:context:
]

{ #category : 'accessing' }
ErInstallations >> location [
	^ location
]

{ #category : 'accessing' }
ErInstallations >> location: aLocation [
	location := aLocation
]

{ #category : 'accessing' }
ErInstallations >> releases [
	^ ((self location / 'releases') gtChildren reversed
		reject: [ :file | (file basename at: 1) = $.])
		collect: [ :file | ErInstallation for: file ]
]
