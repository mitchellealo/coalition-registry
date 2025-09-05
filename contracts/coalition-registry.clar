;; Coalition Registry

;; System failure codes and standardized response handling mechanism
(define-constant FAILURE-RECORD-NOT-FOUND (err u404))
(define-constant FAILURE-NAME-VALIDATION-ERROR (err u410))
(define-constant FAILURE-LOCATION-VALIDATION-ERROR (err u411))
(define-constant FAILURE-DESCRIPTION-VALIDATION-ERROR (err u412))
(define-constant FAILURE-PROJECT-VALIDATION-ERROR (err u413))
(define-constant FAILURE-NO-DATA-PROVIDED (err u414))
(define-constant FAILURE-RECORD-ALREADY-EXISTS (err u409))

;; Professional contributor storage mechanism for skill-based marketplace operations
(define-map professional-contributor-vault
    principal
    {
        display-identifier: (string-ascii 100),
        skill-collection: (list 10 (string-ascii 50)),
        location-identifier: (string-ascii 100),
        profile-description: (string-ascii 500)
    }
)

;; Commercial organization storage mechanism for business entity management
(define-map commercial-organization-vault
    principal
    {
        organization-identifier: (string-ascii 100),
        industry-classification: (string-ascii 50),
        location-identifier: (string-ascii 100)
    }
)

;; Project initiative storage mechanism for collaborative opportunity management
(define-map project-initiative-vault
    principal
    {
        initiative-title: (string-ascii 100),
        initiative-details: (string-ascii 500),
        initiative-creator: principal,
        location-identifier: (string-ascii 100),
        required-capabilities: (list 10 (string-ascii 50))
    }
)

;; Project initiative data retrieval function for external access
(define-read-only (retrieve-initiative-information (initiative-key principal))
    (match (map-get? project-initiative-vault initiative-key)
        found-initiative (ok found-initiative)
        FAILURE-RECORD-NOT-FOUND
    )
)

;; Professional contributor registration function with comprehensive validation
(define-public (register-professional-contributor
    (display-identifier (string-ascii 100))
    (skill-collection (list 10 (string-ascii 50)))
    (location-identifier (string-ascii 100))
    (profile-description (string-ascii 500)))
    (let
        (
            (registering-principal tx-sender)
            (current-registration (map-get? professional-contributor-vault registering-principal))
        )
        (if (is-none current-registration)
            (begin
                (if (or (is-eq display-identifier "")
                        (is-eq location-identifier "")
                        (is-eq (len skill-collection) u0)
                        (is-eq profile-description ""))
                    FAILURE-DESCRIPTION-VALIDATION-ERROR
                    (begin
                        (map-set professional-contributor-vault registering-principal
                            {
                                display-identifier: display-identifier,
                                skill-collection: skill-collection,
                                location-identifier: location-identifier,
                                profile-description: profile-description
                            }
                        )
                        (ok "Professional contributor successfully registered in coalition registry.")
                    )
                )
            )
            FAILURE-RECORD-ALREADY-EXISTS
        )
    )
)

;; Professional contributor profile modification function with validation controls
(define-public (modify-professional-contributor
    (display-identifier (string-ascii 100))
    (skill-collection (list 10 (string-ascii 50)))
    (location-identifier (string-ascii 100))
    (profile-description (string-ascii 500)))
    (let
        (
            (modifying-principal tx-sender)
            (current-registration (map-get? professional-contributor-vault modifying-principal))
        )
        (if (is-some current-registration)
            (begin
                (if (or (is-eq display-identifier "")
                        (is-eq location-identifier "")
                        (is-eq (len skill-collection) u0)
                        (is-eq profile-description ""))
                    FAILURE-DESCRIPTION-VALIDATION-ERROR
                    (begin
                        (map-set professional-contributor-vault modifying-principal
                            {
                                display-identifier: display-identifier,
                                skill-collection: skill-collection,
                                location-identifier: location-identifier,
                                profile-description: profile-description
                            }
                        )
                        (ok "Professional contributor profile successfully modified in coalition registry.")
                    )
                )
            )
            FAILURE-RECORD-NOT-FOUND
        )
    )
)

;; Professional contributor removal function with existence verification
(define-public (remove-professional-contributor)
    (let
        (
            (removing-principal tx-sender)
            (current-registration (map-get? professional-contributor-vault removing-principal))
        )
        (if (is-some current-registration)
            (begin
                (map-delete professional-contributor-vault removing-principal)
                (ok "Professional contributor successfully removed from coalition registry.")
            )
            FAILURE-RECORD-NOT-FOUND
        )
    )
)

;; Commercial organization registration function with comprehensive validation
(define-public (register-commercial-organization
    (organization-identifier (string-ascii 100))
    (industry-classification (string-ascii 50))
    (location-identifier (string-ascii 100)))
    (let
        (
            (registering-principal tx-sender)
            (current-registration (map-get? commercial-organization-vault registering-principal))
        )
        (if (is-none current-registration)
            (begin
                (if (or (is-eq organization-identifier "")
                        (is-eq industry-classification "")
                        (is-eq location-identifier ""))
                    FAILURE-LOCATION-VALIDATION-ERROR
                    (begin
                        (map-set commercial-organization-vault registering-principal
                            {
                                organization-identifier: organization-identifier,
                                industry-classification: industry-classification,
                                location-identifier: location-identifier
                            }
                        )
                        (ok "Commercial organization successfully registered in coalition registry.")
                    )
                )
            )
            FAILURE-RECORD-ALREADY-EXISTS
        )
    )
)

;; Commercial organization profile modification function with validation controls
(define-public (modify-commercial-organization
    (organization-identifier (string-ascii 100))
    (industry-classification (string-ascii 50))
    (location-identifier (string-ascii 100)))
    (let
        (
            (modifying-principal tx-sender)
            (current-registration (map-get? commercial-organization-vault modifying-principal))
        )
        (if (is-some current-registration)
            (begin
                (if (or (is-eq organization-identifier "")
                        (is-eq industry-classification "")
                        (is-eq location-identifier ""))
                    FAILURE-LOCATION-VALIDATION-ERROR
                    (begin
                        (map-set commercial-organization-vault modifying-principal
                            {
                                organization-identifier: organization-identifier,
                                industry-classification: industry-classification,
                                location-identifier: location-identifier
                            }
                        )
                        (ok "Commercial organization profile successfully modified in coalition registry.")
                    )
                )
            )
            FAILURE-RECORD-NOT-FOUND
        )
    )
)

;; Commercial organization removal function with existence verification
(define-public (remove-commercial-organization)
    (let
        (
            (removing-principal tx-sender)
            (current-registration (map-get? commercial-organization-vault removing-principal))
        )
        (if (is-some current-registration)
            (begin
                (map-delete commercial-organization-vault removing-principal)
                (ok "Commercial organization successfully removed from coalition registry.")
            )
            FAILURE-RECORD-NOT-FOUND
        )
    )
)

;; Project initiative creation function with comprehensive validation
(define-public (create-project-initiative
    (initiative-title (string-ascii 100))
    (initiative-details (string-ascii 500))
    (location-identifier (string-ascii 100))
    (required-capabilities (list 10 (string-ascii 50))))
    (let
        (
            (creating-principal tx-sender)
            (current-initiative (map-get? project-initiative-vault creating-principal))
        )
        (if (is-none current-initiative)
            (begin
                (if (or (is-eq initiative-title "")
                        (is-eq initiative-details "")
                        (is-eq location-identifier "")
                        (is-eq (len required-capabilities) u0))
                    FAILURE-PROJECT-VALIDATION-ERROR
                    (begin
                        (map-set project-initiative-vault creating-principal
                            {
                                initiative-title: initiative-title,
                                initiative-details: initiative-details,
                                initiative-creator: creating-principal,
                                location-identifier: location-identifier,
                                required-capabilities: required-capabilities
                            }
                        )
                        (ok "Project initiative successfully created in coalition registry.")
                    )
                )
            )
            FAILURE-RECORD-ALREADY-EXISTS
        )
    )
)

;; Project initiative modification function with validation controls
(define-public (modify-project-initiative
    (initiative-title (string-ascii 100))
    (initiative-details (string-ascii 500))
    (location-identifier (string-ascii 100))
    (required-capabilities (list 10 (string-ascii 50))))
    (let
        (
            (modifying-principal tx-sender)
            (current-initiative (map-get? project-initiative-vault modifying-principal))
        )
        (if (is-some current-initiative)
            (begin
                (if (or (is-eq initiative-title "")
                        (is-eq initiative-details "")
                        (is-eq location-identifier "")
                        (is-eq (len required-capabilities) u0))
                    FAILURE-PROJECT-VALIDATION-ERROR
                    (begin
                        (map-set project-initiative-vault modifying-principal
                            {
                                initiative-title: initiative-title,
                                initiative-details: initiative-details,
                                initiative-creator: modifying-principal,
                                location-identifier: location-identifier,
                                required-capabilities: required-capabilities
                            }
                        )
                        (ok "Project initiative successfully modified in coalition registry.")
                    )
                )
            )
            FAILURE-RECORD-NOT-FOUND
        )
    )
)

;; Project initiative removal function with existence verification
(define-public (remove-project-initiative)
    (let
        (
            (removing-principal tx-sender)
            (current-initiative (map-get? project-initiative-vault removing-principal))
        )
        (if (is-some current-initiative)
            (begin
                (map-delete project-initiative-vault removing-principal)
                (ok "Project initiative successfully removed from coalition registry.")
            )
            FAILURE-RECORD-NOT-FOUND
        )
    )
)

