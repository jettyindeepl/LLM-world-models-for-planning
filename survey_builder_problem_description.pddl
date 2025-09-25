(define (problem survey_implementation)
  (:domain survey_builder)
  
  ;; Initial condition
  (:objects
    doc1 - prereg_doc
    survey - survey_document
    blk - block
    title - survey_title
    introduction - survey_introduction
    question - question_element
    conclusion - survey_conclusion
  )

  (:init
    ;; The only initial condition is that the pre-registration document exists
    (pre-registration-document doc1)
  )
  
  ;; Goal state
  (:goal
    (and
      ;; The document is parsed
      ;;(document-parsed doc1)
      ;; The survey form is created
      ;;(survey-form-created doc1)
      ;; The survey title is extracted and inserted
      ;;(survey-title-extracted doc1)
      ;;(block-created block1)
      ;;(block-associated-with-survey block1 doc1)
      ;;(survey-title-inserted block1)
      ;; The introduction is inserted after the title
      ;;(introduction-inserted block1)
      ;; The questions are extracted and inserted
      ;;(question-extracted question1)
      ;;(question-inserted question1 block1)
      ;; The conclusion is inserted
      (conclusion-inserted)
    )
  )
)
