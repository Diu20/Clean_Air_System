package com.cleanAir.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Table(name = "pollution_reports")
@Component
public class Citizen_03_AddReport {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;
	private String citizenContactId;
	private String location;
	private String pollutionType;
	private String description;
	private String date;
	private String status;
	private String comment;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getCitizenContactId() {
		return citizenContactId;
	}
	public void setCitizenContactId(String citizenContactId) {
		this.citizenContactId = citizenContactId;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public String getPollutionType() {
		return pollutionType;
	}
	public void setPollutionType(String pollutionType) {
		this.pollutionType = pollutionType;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getComment() {
		return comment;
	}
	public void setComment(String comment) {
		this.comment = comment;
	}
	public Citizen_03_AddReport(int id, String citizenContactId, String location, String pollutionType,
			String description, String date, String status, String comment) {
		super();
		this.id = id;
		this.citizenContactId = citizenContactId;
		this.location = location;
		this.pollutionType = pollutionType;
		this.description = description;
		this.date = date;
		this.status = status;
		this.comment = comment;
	}
	public Citizen_03_AddReport() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "Citizen_03_AddReport [id=" + id + ", citizenContactId=" + citizenContactId + ", location=" + location
				+ ", pollutionType=" + pollutionType + ", description=" + description + ", date=" + date + ", status="
				+ status + ", comment=" + comment + "]";
	}

	

}
