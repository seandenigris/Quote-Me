Extension { #name : 'LeTextualSnippetViewModel' }

{ #category : '*QuoteMe-GToolkit' }
LeTextualSnippetViewModel >> citeOnPageGtActionFor: anAction [
	<gtAction>

	^ anAction dropdown
		label: 'Cite on page';
		icon: BrGlamorousVectorIcons search;
		target: LeSnippetContextMenuActionTarget uniqueInstance;
		priority: 10;
		content: [ :anActionElement :aHostElement :anExplicitMenu |
			QuLeCiteOnPage new
				sourceSnippetsAdd: self snippetModel;
				magritteFormExecuting ]
]
