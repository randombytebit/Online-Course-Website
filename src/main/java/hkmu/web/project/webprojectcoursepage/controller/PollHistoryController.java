package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.dto.PollResultDTO;
import hkmu.web.project.webprojectcoursepage.model.Poll;
import hkmu.web.project.webprojectcoursepage.model.PollHistory;
import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.repository.PollHistoryRepository;
import hkmu.web.project.webprojectcoursepage.repository.PollRepository;
import hkmu.web.project.webprojectcoursepage.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.server.ResponseStatusException;

import java.util.*;
import java.util.stream.Collectors;

@Controller
public class PollHistoryController {

    private final PollHistoryRepository pollHistoryRepository;
    private final PollRepository pollRepository;
    private final UserRepository userRepository;

    @Autowired
    public PollHistoryController(PollHistoryRepository pollHistoryRepository,
                                 PollRepository pollRepository, UserRepository userRepository) {
        this.pollHistoryRepository = pollHistoryRepository;
        this.pollRepository = pollRepository;
        this.userRepository = userRepository;
    }

//    @PreAuthorize("hasAnyAuthority('teacher', 'admin')")
    @GetMapping("/pollActivity/{pollIDString}")
    public String pollHistoryPageByID(@PathVariable String pollIDString, Model model) {

        Poll pollInfo = null;
        UUID pollID = null;

        try {
            pollID = UUID.fromString(pollIDString);
            pollInfo = pollRepository.findById(pollID)
                    .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Poll not found"));
        } catch (IllegalArgumentException error) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Poll not found");
        }

        model.addAttribute("pollInfo", pollInfo);

        // Fetch history entries
        Collection<PollHistory> history = pollHistoryRepository.findAllByPoll_Id(pollID);

        // Create option letter to name mapping
        Map<String, String> optionNames = new HashMap<>();
        if (pollInfo != null) {
            optionNames.put("A", pollInfo.getOption1());
            optionNames.put("B", pollInfo.getOption2());
            optionNames.put("C", pollInfo.getOption3());
            optionNames.put("D", pollInfo.getOption4());
        }
        model.addAttribute("optionNames", optionNames);
        model.addAttribute("pollHistEntry", history);

        // Calculate total votes
        int totalVotes = pollHistoryRepository.countByPoll_Id(pollID);
        model.addAttribute("totalVotes", totalVotes);

        // Calculate statistics for each option
        Map<String, Long> optionCounts = history.stream()
                .collect(Collectors.groupingBy(PollHistory::getPollOption, Collectors.counting()));

        List<PollResultDTO> pollResults = new ArrayList<>();
        for (Map.Entry<String, Long> entry : optionCounts.entrySet()) {
            String option = entry.getKey();
            long count = entry.getValue();
            double percentage = totalVotes > 0 ? (count * 100.0) / totalVotes : 0.0;
            pollResults.add(new PollResultDTO(option, count, percentage));
        }

        // Convert list to map for easier access in JSP
        Map<String, PollResultDTO> resultMap = new HashMap<>();
        resultMap.put("A", new PollResultDTO("A", 0, 0));
        resultMap.put("B", new PollResultDTO("B", 0, 0));
        resultMap.put("C", new PollResultDTO("C", 0, 0));
        resultMap.put("D", new PollResultDTO("D", 0, 0));

        // Override with actual results
        for (PollResultDTO result : pollResults) {
            resultMap.put(result.getOption(), result);
        }

        model.addAttribute("pollResults", resultMap);
        model.addAttribute("historyCurrentPage", 1);

        model.addAttribute("pageView", "../../WEB-INF/jsp/voteActivityView.jsp");

        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @PostMapping("/pollActivity/{pollIDString}")
    public String pollHistoryPageByIDPaginated(
            @PathVariable String pollIDString,
            @RequestParam(value = "historyPage", defaultValue = "1") int historyPage,
            Model model) {

        Poll pollInfo = null;
        UUID pollID = null;

        try {
            pollID = UUID.fromString(pollIDString);
            pollInfo = pollRepository.findById(pollID)
                    .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Poll not found"));
        } catch (IllegalArgumentException error) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Poll not found");
        }

        model.addAttribute("pollInfo", pollInfo);

        // Fetch history entries
        Collection<PollHistory> history = pollHistoryRepository.findAllByPoll_Id(pollID);

        // Create option letter to name mapping
        Map<String, String> optionNames = new HashMap<>();
        if (pollInfo != null) {
            optionNames.put("A", pollInfo.getOption1());
            optionNames.put("B", pollInfo.getOption2());
            optionNames.put("C", pollInfo.getOption3());
            optionNames.put("D", pollInfo.getOption4());
        }
        model.addAttribute("optionNames", optionNames);
        model.addAttribute("pollHistEntry", history);

        // Calculate total votes
        int totalVotes = pollHistoryRepository.countByPoll_Id(pollID);
        model.addAttribute("totalVotes", totalVotes);

        // Calculate statistics for each option
        Map<String, Long> optionCounts = history.stream()
                .collect(Collectors.groupingBy(PollHistory::getPollOption, Collectors.counting()));

        List<PollResultDTO> pollResults = new ArrayList<>();
        for (Map.Entry<String, Long> entry : optionCounts.entrySet()) {
            String option = entry.getKey();
            long count = entry.getValue();
            double percentage = totalVotes > 0 ? (count * 100.0) / totalVotes : 0.0;
            pollResults.add(new PollResultDTO(option, count, percentage));



        }

        // Convert list to map for easier access in JSP
        Map<String, PollResultDTO> resultMap = new HashMap<>();
        resultMap.put("A", new PollResultDTO("A", 0, 0));
        resultMap.put("B", new PollResultDTO("B", 0, 0));
        resultMap.put("C", new PollResultDTO("C", 0, 0));
        resultMap.put("D", new PollResultDTO("D", 0, 0));

        // Override with actual results
        for (PollResultDTO result : pollResults) {
            resultMap.put(result.getOption(), result);
        }

        model.addAttribute("pollResults", resultMap);
        model.addAttribute("historyCurrentPage", 1);

        model.addAttribute("optionNames", optionNames);
        model.addAttribute("pollHistEntry", history);
        model.addAttribute("historyCurrentPage", historyPage);
        model.addAttribute("activePage", "pollActivity");

        return "forward:/WEB-INF/jsp/index.jsp";

    }

    @GetMapping("/pollHistory")
    public String pollHistorySelf(HttpSession httpSession, Model model) {
        String userId = (String) httpSession.getAttribute("userId");
        
        if (userId == null) {
            // User is not logged in
            model.addAttribute("error", "Please log in to view your poll history");
            return "redirect:/index";  // Redirect to your login page
        }
        
        try {
            UUID userID = UUID.fromString(userId);
            
            // Fetch user's poll history
            Collection<PollHistory> userHistory = pollHistoryRepository.findAllByUser_Id(userID);
            model.addAttribute("pollHistEntry", userHistory);
            
            // Get unique polls that the user has voted on
            Set<Poll> userPolls = userHistory.stream()
                .map(PollHistory::getPoll)
                .collect(Collectors.toSet());
            model.addAttribute("userPolls", userPolls);
            
            model.addAttribute("userID", userID);
            
            // Add option names for each poll and user's votes
            Map<UUID, Map<String, String>> pollOptionsMap = new HashMap<>();
            Map<UUID, String> userVotesMap = new HashMap<>();
            
            for (Poll poll : userPolls) {
                // Store option names
                Map<String, String> optionNames = new HashMap<>();
                optionNames.put("A", poll.getOption1());
                optionNames.put("B", poll.getOption2());
                optionNames.put("C", poll.getOption3());
                optionNames.put("D", poll.getOption4());
                pollOptionsMap.put(poll.getId(), optionNames);
                
                // Find user's vote for this poll
                userHistory.stream()
                    .filter(h -> h.getPoll().getId().equals(poll.getId()))
                    .findFirst()
                    .ifPresent(vote -> userVotesMap.put(poll.getId(), vote.getPollOption()));
            }
            
            model.addAttribute("pollOptionsMap", pollOptionsMap);
            model.addAttribute("userVotesMap", userVotesMap);

            model.addAttribute("activePage", "pollHistory");
            return "forward:/WEB-INF/jsp/index.jsp";
            
        } catch (IllegalArgumentException error) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid user ID format");
        }
    }

    @GetMapping("/pollActivity")
    public String pollHistoryPageAll(Model model) {
        // Fetch all polls
        Collection<Poll> allPolls = pollRepository.findAll();
        model.addAttribute("pollEntries", allPolls);
        model.addAttribute("pollCurrentPage", 1); // Set initial poll page

        // Fetch all users
        Collection<User> allUsers = userRepository.findAll();
        model.addAttribute("userEntries", allUsers);
        model.addAttribute("currentPage", 1); // Set initial user page

        model.addAttribute("activePage", "pollActivity");
        model.addAttribute("pageView", "../../WEB-INF/jsp/voteActivityIndex.jsp");

        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @PostMapping("/pollActivity")
    public String pollHistoryPageAllPaginated(
            @RequestParam(value = "page", defaultValue = "1") int userPage,
            @RequestParam(value = "pollPage", defaultValue = "1") int pollPage,
            Model model) {
        // Fetch all polls
        Collection<Poll> allPolls = pollRepository.findAll();
        model.addAttribute("pollEntries", allPolls);
        model.addAttribute("pollCurrentPage", pollPage);

        // Fetch all users
        Collection<User> allUsers = userRepository.findAll();
        model.addAttribute("userEntries", allUsers);
        model.addAttribute("currentPage", userPage);

        model.addAttribute("pageView", "../../WEB-INF/jsp/voteActivityIndex.jsp");

        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @GetMapping("/pollActivity/user/{userIDString}")
    public String pollHistoryForUser(@PathVariable String userIDString, Model model) {
        // Fetch all polls

        UUID userID;

        try {
            userID = UUID.fromString(userIDString);

            Optional<User> userInfo = userRepository.findById(userID);
            model.addAttribute("userInfo", userInfo);

            // Fetch user's poll history
            Collection<PollHistory> userHistory = pollHistoryRepository.findAllByUser_Id(userID);
            model.addAttribute("pollHistEntry", userHistory);

            // Get unique polls that the user has voted on
            Set<Poll> userPolls = userHistory.stream()
                    .map(PollHistory::getPoll)
                    .collect(Collectors.toSet());
            model.addAttribute("userPolls", userPolls);

            model.addAttribute("userID", userID);

            // Add option names for each poll and user's votes
            Map<UUID, Map<String, String>> pollOptionsMap = new HashMap<>();
            Map<UUID, String> userVotesMap = new HashMap<>();

            for (Poll poll : userPolls) {
                // Store option names
                Map<String, String> optionNames = new HashMap<>();
                optionNames.put("A", poll.getOption1());
                optionNames.put("B", poll.getOption2());
                optionNames.put("C", poll.getOption3());
                optionNames.put("D", poll.getOption4());
                pollOptionsMap.put(poll.getId(), optionNames);

                // Find user's vote for this poll
                userHistory.stream()
                        .filter(h -> h.getPoll().getId().equals(poll.getId()))
                        .findFirst()
                        .ifPresent(vote -> userVotesMap.put(poll.getId(), vote.getPollOption()));
            }

            model.addAttribute("pollOptionsMap", pollOptionsMap);
            model.addAttribute("userVotesMap", userVotesMap);



            model.addAttribute("pageView", "../../WEB-INF/jsp/voteActivityUser.jsp");

            return "forward:/WEB-INF/jsp/index.jsp";

        } catch (IllegalArgumentException error) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid user ID format");
        }

    }

}

