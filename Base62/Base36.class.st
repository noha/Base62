"
I'm a utility to produce a short string represenation from a number. I'm used by url shorteners like bit.ly or google.  The alphabet I'm encoding on contains digits and lowercase letters. To try do

Base36 fromNumber: SmallInteger maxVal 

and 

Base36 toNumber: 'hra0hr'

You can also go from string to Base36 string. The input string is then treated as number.

Base36 fromString: 'hello'
Base36 toString:  '5pzcszu7' 

If encoding is an issue strings can be converted to some native encoding before converted to Base36

Base36 fromString: 'hell', (Character value: 246) asString encoding: 'utf-8'
Base36 toString:  '14orf27bg6' encoding: 'utf-8'
"
Class {
	#name : 'Base36',
	#superclass : 'Object',
	#classInstVars : [
		'Characters'
	],
	#category : 'Base62',
	#package : 'Base62'
}

{ #category : 'as yet unclassified' }
Base36 class >> alphabet [
	^   ($0 to: $9), Character alphabet 
]

{ #category : 'as yet unclassified' }
Base36 class >> basicToNumber: aString [ 
	| number  |
	number := 0.
	(aString size to: 1 by: -1) do: [ :index |
		number := number + (((Characters indexOf: (aString at: index))  - 1) * (Characters size raisedTo: index - 1))  ].
	^ number
]

{ #category : 'as yet unclassified' }
Base36 class >> fromByteArray: aByteArray [
	^ self fromNumber: aByteArray asInteger
]

{ #category : 'as yet unclassified' }
Base36 class >> fromNumber: aNumber [
	| value reminder |
	value := aNumber.
	^ ( String streamContents: [ :stream |
		[ value > 0  ] whileTrue: [ 
			reminder := value % Characters size.
			stream nextPut: (self alphabet at: reminder + 1).
			value := (value / Characters size)  truncated ]  ] ) reverse
]

{ #category : 'as yet unclassified' }
Base36 class >> fromString: aString [
	^ self fromString: aString encoding: nil
]

{ #category : 'as yet unclassified' }
Base36 class >> fromString: aString encoding: anEncodingName [
	^ self fromByteArray: (
		anEncodingName 
			ifNotNil: [ aString encodeWith: anEncodingName ]
			ifNil: [ aString asByteArray ])
]

{ #category : 'as yet unclassified' }
Base36 class >> initialize [
	Characters := self alphabet
]

{ #category : 'as yet unclassified' }
Base36 class >> toByteArray: aString [ 
	^ (self toNumber: aString) asByteArray
]

{ #category : 'as yet unclassified' }
Base36 class >> toNumber: aString [ 
	^ self basicToNumber: aString reversed asLowercase
]

{ #category : 'accessing' }
Base36 class >> toString: aString [ 
	^ (self toByteArray: aString) asString
]

{ #category : 'accessing' }
Base36 class >> toString: aString encoding: anEncodingName [
	| bytes |
	bytes := self toByteArray: aString.
	^ anEncodingName 
		ifNotNil: [ bytes decodeWith: anEncodingName ]
		ifNil: [ bytes asString  ]
]
