Class {
	#name : 'Base62Tests',
	#superclass : 'TestCase',
	#category : 'Base62',
	#package : 'Base62'
}

{ #category : 'as yet unclassified' }
Base62Tests >> testBase36WithUppercase [
	self assert: (Base36 toNumber: (Base36 fromNumber: 16) asUppercase) = 16
]

{ #category : 'as yet unclassified' }
Base62Tests >> testBasicEncode [
	| string |
	string := Base62 fromNumber: 1000.
	self assert: string = 'g8'.
	self assert: (Base62 toNumber: 'g8') = 1000
]

{ #category : 'as yet unclassified' }
Base62Tests >> testEncodedStringEncode [
	| string |
	string := Base62 fromString: 'Dörrobst' encoding: 'utf-8'.
	self assert: string = 'onm9gQHocgD2'.
	self assert: (Base62 toString: string encoding: 'utf-8') = 'Dörrobst'
]

{ #category : 'as yet unclassified' }
Base62Tests >> testStringEncode [
	| string |
	string := Base62 fromString: 'hello'.
	self assert: string equals: '7TqlfhZ'.
	self assert: (Base62 toString: string) equals: 'hello'
]
