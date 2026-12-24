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
	^ (self location / 'releases') gtChildren reversed
		reject: [ :file | (file basename at: 1) = $.]
]
