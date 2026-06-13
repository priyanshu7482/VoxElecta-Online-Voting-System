package com.voting.service;

import com.voting.dao.CandidateDAO;
import com.voting.dao.VoteDAO;
import com.voting.dao.VoterDAO;
import com.voting.model.Candidate;
import com.voting.model.Vote;
import com.voting.model.Voter;
import org.mindrot.jbcrypt.BCrypt;  // ✅ BCrypt import
 
import java.util.List;
 
public class VotingService {
 
    private VoterDAO voterDAO;
    private CandidateDAO candidateDAO;
    private VoteDAO voteDAO;
 
    public VotingService() {
        this.voterDAO = new VoterDAO();
        this.candidateDAO = new CandidateDAO();
        this.voteDAO = new VoteDAO();
    }
 
    // ── VOTER ──────────────────────────────────────────────
 
    public String registerVoter(String name, String email, String password) {
        Voter existing = voterDAO.getVoterByEmail(email);
        if (existing != null) return "Email already registered!";
 
        // ✅ Password hash karke save karo
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
 
        voterDAO.registerVoter(new Voter(name, email, hashedPassword));
        return "success";
    }
 
    public Voter loginVoter(String email, String password) {
        Voter voter = voterDAO.getVoterByEmail(email);
 
        // ✅ BCrypt se verify karo
        if (voter != null && BCrypt.checkpw(password, voter.getPassword())) return voter;
 
        return null;
    }
 
    // ── CANDIDATE ──────────────────────────────────────────
 
    public void addCandidate(String name, String party) {
        candidateDAO.addCandidate(new Candidate(name, party));
    }
 
    public List<Candidate> getAllCandidates() {
        return candidateDAO.getAllCandidates();
    }
 
    public void deleteCandidate(int id) {
        candidateDAO.deleteCandidate(id);
    }
 
    // ── VOTE ───────────────────────────────────────────────
 
    public String castVote(int voterId, int candidateId) {
        Voter voter = voterDAO.getVoterById(voterId);
        if (voter == null)        return "Voter not found!";
        if (voter.isHasVoted())   return "Aap pehle hi vote kar chuke hain!";
 
        Candidate candidate = candidateDAO.getCandidateById(candidateId);
        if (candidate == null)    return "Candidate not found!";
 
        voteDAO.castVote(new Vote(voter, candidate));
 
        voter.setHasVoted(true);
        voterDAO.updateVoter(voter);
 
        candidate.setVoteCount(candidate.getVoteCount() + 1);
        candidateDAO.updateCandidate(candidate);
 
        return "success";
    }
 
    // ── RESULTS ────────────────────────────────────────────
 
    public List<Candidate> getResults() {
        List<Candidate> list = candidateDAO.getAllCandidates();
        list.sort((a, b) -> b.getVoteCount() - a.getVoteCount());
        return list;
    }
}