//! A compact, deterministic event transcript for a normal user session.
//!
//! Keeping the complete event-name sequence here makes accidental changes to
//! the integration surface visible without depending on generated addresses
//! or ledger-specific values.

use super::*;
use soroban_sdk::vec;

#[test]
fn scripted_session_snapshots_the_full_event_list() {
    let s = setup();
    let env = &s.env;
    let client = TipSplitterClient::new(env, &s.contract);
    let token_admin = token::StellarAssetClient::new(env, &s.token);
    let owner = Address::generate(env);
    let recipient = Address::generate(env);
    let tipper = Address::generate(env);
    let jar = String::from_str(env, "@session");

    token_admin.mint(&tipper, &1_000);
    client.create_jar(
        &owner,
        &jar,
        &vec![
            env,
            Split {
                to: recipient,
                bps: 10_000,
            },
        ],
    );
    client.set_min_tip_amount(&jar, &Some(100));
    client.tip(&tipper, &jar, &250, &String::from_str(env, "session"));

    // This is the reviewable snapshot: include every event emitted by the
    // scripted flow, in order, rather than asserting only the final tip.
    let event_names: std::vec::Vec<Symbol> = env
        .events()
        .all()
        .iter()
        .filter(|(address, _, _)| *address == s.contract)
        .filter_map(|(_, topics, _)| topics.get(0))
        .filter_map(|topic| Symbol::try_from_val(env, topic).ok())
        .collect();

    assert_eq!(
        event_names,
        vec![
            env,
            symbol_short!("jar_crtd"),
            symbol_short!("min_tip"),
            symbol_short!("tip"),
        ],
        "the scripted session event transcript changed"
    );
}
