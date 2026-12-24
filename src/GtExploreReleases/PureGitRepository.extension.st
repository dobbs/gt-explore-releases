Extension { #name : 'PureGitRepository' }

{ #category : '*GtExploreReleases' }
PureGitRepository >> printOn: stream [
	super printOn: stream.
	stream nextPut: $(.
	location ifNotNil: [
		stream nextPutAll: '.../'. 
		stream nextPutAll: location parent basename.
		stream nextPut: $/.
		stream nextPutAll: location basename
	].
	stream nextPut: $)
]
