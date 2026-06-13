package com.voting.dao;

import com.voting.model.Candidate;
import com.voting.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class CandidateDAO {

    public void addCandidate(Candidate candidate) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.persist(candidate);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }

    public Candidate getCandidateById(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Candidate.class, id);
        } finally {
            session.close();
        }
    }

    public List<Candidate> getAllCandidates() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery("FROM Candidate", Candidate.class).list();
        } finally {
            session.close();
        }
    }

    public void updateCandidate(Candidate candidate) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.merge(candidate);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }

    public void deleteCandidate(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Candidate candidate = session.get(Candidate.class, id);
            if (candidate != null) session.remove(candidate);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }
}