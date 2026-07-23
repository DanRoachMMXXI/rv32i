# LSU
- partial forwarding
    - probably implement the new logic before removing the old logic
        - add a new ldq_forwarded_bytes field to the load queue
        - determine what to do about ldq_forward_stq_tag
        - implement new partial forwarding search in the load_store_dep_checker
            - probably remove youngest_entry_select, OR use this for each byte which seems
              absolutely cancerous in terms of the amount of hardware it will generate
            - resources on unaligned forwarding
                - https://stackoverflow.com/questions/42210733/how-does-store-to-load-forwarding-happens-in-case-of-unaligned-memory-access
                which links to
                - https://blog.stuffedcow.net/2014/01/x86-memory-disambiguation/
                    - This states that, as of 2014/01/09, x86 did not do partial forwarding as it
                      was rare, and the behavior is to wait for the store to commit
                      I could try it as a bit of a challenge and a time killer
- the LSU needs to manage broadcasting loaded values to the CDB
    - change load_queue to not set ldq_succeeded for partially forwarded values
    - add data_bus_output_buffer to the load_store_unit and signals to the cdb_arbiter
    - once load_succeeded is set and any merging with partially forwarded values is done, we can
      broadcast the value to the CDB
- consider changing the LSU/cache interface such that the cache stores the load queue index/tag of
  the value it's fetching rather than the ROB.  I need to try to remember why I picked ROB tag, I
  think because I planned on having the cache broadcast the fetched value directly to the CDB, which
  I am not planning on doing now.


# cache
- miss folding and miss target (or secondary miss) tracking in the MSHR
