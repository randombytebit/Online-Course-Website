package hkmu.web.project.webprojectcoursepage.dto;

public class PollResultDTO {
    private String option; // e.g., "A", "B", "C", "D"
    private long count;
    private double percentage;

    public PollResultDTO(String option, long count, double percentage) {
        this.option = option;
        this.count = count;
        this.percentage = percentage;
    }

    // Getters and Setters
    public String getOption() {
        return option;
    }

    public void setOption(String option) {
        this.option = option;
    }

    public long getCount() {
        return count;
    }

    public void setCount(long count) {
        this.count = count;
    }

    public double getPercentage() {
        return percentage;
    }

    public void setPercentage(double percentage) {
        this.percentage = percentage;
    }
}
