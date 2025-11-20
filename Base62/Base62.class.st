"
I'm like Base36. For conversion I use an alphabet containing also uppercase letters. Using a larger alphabet I produce shorter string representations that are case sensitive. 
"
Class {
	#name : 'Base62',
	#superclass : 'Base36',
	#category : 'Base62',
	#package : 'Base62'
}

{ #category : 'as yet unclassified' }
Base62 class >> alphabet [
	^  super alphabet, Character alphabet asUppercase
]

{ #category : 'as yet unclassified' }
Base62 class >> initialize [
	Characters := self alphabet
]

{ #category : 'as yet unclassified' }
Base62 class >> toNumber: aString [ 
	^ self basicToNumber: aString reversed
]
