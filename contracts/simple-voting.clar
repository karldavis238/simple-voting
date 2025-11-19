;; ------------------------------------------------------------
;; simple-voting.clar
;; A minimal skeleton for a decentralized voting system.
;; ------------------------------------------------------------

;; ---------------------------
;; Data Variables & Maps
;; ---------------------------

;; Contract owner (creator)
(define-data-var owner principal tx-sender)

;; Store proposals by ID
(define-map proposals
  { id: uint }
  { description: (string-ascii 100), votes: uint })

;; Track addresses that have voted on a proposal
(define-map has-voted
  { proposal-id: uint, voter: principal }
  { voted: bool })

;; ---------------------------
;; Errors
;; ---------------------------

(define-constant ERR-NOT-OWNER (err u100))
(define-constant ERR-ALREADY-VOTED (err u101))
(define-constant ERR-PROPOSAL-NOT-FOUND (err u102))

;; ---------------------------
;; Helpers
;; ---------------------------

(define-read-only (is-owner (caller principal))
  (ok (is-eq caller (var-get owner)))
)

(define-read-only (get-proposal (id uint))
  (match (map-get? proposals { id: id })
    proposal (ok proposal)
    ERR-PROPOSAL-NOT-FOUND
  )
)

;; ---------------------------
;; Public Functions
;; ---------------------------

;; Create a new proposal (only owner)
(define-public (create-proposal (id uint) (description (string-ascii 100)))
  (begin
    (if (not (is-eq tx-sender (var-get owner)))
        ERR-NOT-OWNER
        (begin
          (map-set proposals
            { id: id }
            { description: description, votes: u0 })
          (ok id)
        )
    ))
)

;; Vote on a proposal (one vote per user per proposal)
(define-public (vote (id uint))
  (begin
    ;; Check proposal exists
    (try! (get-proposal id))

    ;; Prevent double-voting
    (match (map-get? has-voted { proposal-id: id, voter: tx-sender })
      existing ERR-ALREADY-VOTED
      (begin
        ;; Record vote
        (map-set has-voted
          { proposal-id: id, voter: tx-sender }
          { voted: true })

        ;; Increase vote count
        (let ((proposal (unwrap! (map-get? proposals { id: id }) ERR-PROPOSAL-NOT-FOUND)))
          (map-set proposals
            { id: id }
            { description: (get description proposal),
              votes: (+ (get votes proposal) u1) })
        )
        (ok true)
      )
    )
  )
)

;; View votes for a proposal
(define-read-only (get-votes (id uint))
  (match (map-get? proposals { id: id })
    proposal (ok (get votes proposal))
    ERR-PROPOSAL-NOT-FOUND
  )
)

