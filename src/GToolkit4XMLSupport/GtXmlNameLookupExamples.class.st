"
I show that attributes and namespace prefixes of XML elements are found by their name given as a String or as a Symbol.
"
Class {
	#name : #GtXmlNameLookupExamples,
	#superclass : #Object,
	#category : #'GToolkit4XMLSupport-Examples'
}

{ #category : #examples }
GtXmlNameLookupExamples >> attributesAreFoundByAStringOrASymbol [
	"Attribute names are Strings; a Symbol finds the same attribute"

	<gtExample>
	<return: #XMLElement>
	| anElement |
	anElement := self elementWithAttributesAndPrefix.
	self assert: (anElement attributeAt: #id) equals: '1'.
	self assert: (anElement attributeAt: 'id') equals: '1'.
	self assert: (anElement includesAttribute: #id).
	anElement attributeAt: #id put: '2'.
	self assert: (anElement attributeAt: 'id') equals: '2'.
	self assert: anElement attributeNames asArray equals: #('id').
	anElement attributeAt: #other put: '3'.
	self assert: (anElement attributeAt: 'other') equals: '3'.
	self assert: (anElement removeAttribute: #other) equals: '3'.
	self assert: (anElement includesAttribute: 'other') not.
	^ anElement
]

{ #category : #examples }
GtXmlNameLookupExamples >> elementWithAttributesAndPrefix [
	<gtExample>
	<return: #XMLElement>
	^ (XMLDOMParser parse: '<a id="1" xmlns:p="urn:p"><p:b/></a>') root
]

{ #category : #examples }
GtXmlNameLookupExamples >> prefixesAreResolvedByAStringOrASymbol [
	"Namespace prefixes are Strings; a Symbol resolves the same prefix"

	<gtExample>
	<return: #XMLElement>
	| anElement |
	anElement := self elementWithAttributesAndPrefix.
	self assert: (anElement resolvePrefix: #p) equals: 'urn:p'.
	self assert: (anElement resolvePrefix: 'p') equals: 'urn:p'.
	self assert: (anElement resolvePrefix: #xml) equals: (anElement resolvePrefix: 'xml').
	^ anElement
]
