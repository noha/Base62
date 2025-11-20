Class {
	#name : 'BaselineOfBase62',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfBase62',
	#package : 'BaselineOfBase62'
}

{ #category : 'baselines' }
BaselineOfBase62 >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ 
			
			spec
				package: #'Base62'.
			spec
			group: 'Core' with: #('Base62');
			group: 'default' with: #('Core') ]

]
