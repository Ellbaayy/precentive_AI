<?php
require 'config.php';

 $apiKey = 'AIzaSyAE1WHtsXOJb-3b6LZSj9KeO5MYfoGuEnc'; 
 $url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=" . $apiKey;

header('Content-Type: application/json');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    $action = $input['action'] ?? 'recommend';

    // SCENARIO 1: RECOMMENDATION (Logic Lama)
    if ($action === 'recommend') {
        $userPref = $input['preferences'] ?? [];
        
        $stmt = $pdo->query("SELECT * FROM fragrances");
        $fragrancesDb = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        $fragranceContext = "";
        foreach ($fragrancesDb as $f) {
            $imgUrl = isset($f['image_url']) ? $f['image_url'] : 'No Image';
            $fragranceContext .= "- {$f['brand']} {$f['name']} (ImageURL: {$imgUrl}, Family: {$f['scent_family']}, Top: {$f['top_notes']}, Mood: {$f['mood_tags']})\n";
        }

        $promptText = "
        You are Prescentive AI, a sophisticated fragrance expert.
        Your task is to select the 3 BEST perfumes from the following database list based on user preferences.
        
        FRAGRANCE DATABASE:
        $fragranceContext

        USER PREFERENCES:
        - Occasion: {$userPref['occasion']}
        - Scent Direction: {$userPref['scent']}
        - Mood: {$userPref['mood']}
        - Experience Level: {$userPref['level']}
        - Notes to Avoid: {$userPref['avoid']}

        INSTRUCTIONS:
        1. Analyze user preferences.
        2. Choose 3 most suitable perfumes from the DATABASE above.
        3. Explain 'Why it fits' emotionally and logically.
        4. Return the RESULT in pure JSON format (without markdown code blocks) with the following structure.
        5. IMPORTANT: You must copy the 'ImageURL' exactly from the DATABASE to the 'image_url' field in the JSON output.
        
        JSON STRUCTURE:
        {
          \"recommendations\": [
            {
              \"brand\": \"Brand Name\",
              \"name\": \"Perfume Name\",
              \"image_url\": \"Exact ImageURL from the database\",
              \"scent_family\": \"Family\",
              \"top_notes\": \"...\",
              \"middle_notes\": \"...\",
              \"base_notes\": \"...\",
              \"longevity\": \"...\",
              \"projection\": \"...\",
              \"best_occasion\": \"...\",
              \"reason\": \"Reason why it fits...\",
              \"odor_safe\": \"High/Medium/Low\"
            }
          ]
        }
        ";
        
        callGeminiAPI($url, $promptText);
    } 
    
    // SCENARIO 2: GET PURCHASE LINKS (Logic Baru)
    elseif ($action === 'get_links') {
        $brand = $input['brand'] ?? '';
        $name = $input['name'] ?? '';
        $searchQuery = urlencode($brand . " " . $name);

        $promptText = "
        You are a helpful shopping assistant for fragrances in Indonesia.
        Your task is to provide purchase options for the perfume: '$brand $name'.

        INSTRUCTIONS:
        1. ONLINE: Create search URLs for Shopee, Tokopedia, and Lazada using this exact query: '$searchQuery'.
           - Shopee Format: https://shopee.co.id/search?keyword=...
           - Tokopedia Format: https://www.tokopedia.com/search?st=product&q=...
           - Lazada Format: https://www.lazada.co.id/catalog/?q=...
        
        2. OFFLINE: Recommend 2 popular physical perfume store chains in Indonesia (e.g., VOYAGE, SEIBI, Parfum Palace, First Perfume) that likely carry '$brand'. Create a Google Maps search link for them.
           - Maps Format: https://www.google.com/maps/search/...

        3. Return ONLY valid JSON without markdown.
        
        JSON STRUCTURE:
        {
          \"online\": [
            { \"store\": \"Shopee\", \"url\": \"...\" },
            { \"store\": \"Tokopedia\", \"url\": \"...\" },
            { \"store\": \"Lazada\", \"url\": \"...\" }
          ],
          \"offline\": [
            { \"store\": \"Store Name 1\", \"maps_url\": \"...\" },
            { \"store\": \"Store Name 2\", \"maps_url\": \"...\" }
          ]
        }
        ";

        callGeminiAPI($url, $promptText);
    }
}

// Fungsi Helper untuk memanggil Gemini
function callGeminiAPI($url, $prompt) {
    $data = [
        'contents' => [
            ['parts' => [['text' => $prompt]]]
        ]
    ];

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
    curl_setopt($ch, CURLOPT_POST, 1);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
    curl_setopt($ch, CURLOPT_HTTPHEADER, ['Content-Type: application/json']);

    $response = curl_exec($ch);
    curl_close($ch);

    $result = json_decode($response, true);
    
    if (isset($result['candidates'][0]['content']['parts'][0]['text'])) {
        $aiText = $result['candidates'][0]['content']['parts'][0]['text'];
        
        $cleanJson = trim($aiText);
        if (strpos($cleanJson, '```json') === 0) {
            $cleanJson = substr($cleanJson, 7);
            $cleanJson = substr($cleanJson, 0, -3);
        } elseif (strpos($cleanJson, '```') === 0) {
            $cleanJson = substr($cleanJson, 3);
            $cleanJson = substr($cleanJson, 0, -3);
        }
        
        echo trim($cleanJson);
    } else {
        echo json_encode(['error' => 'Failed to get response from AI', 'details' => $result]);
    }
}
?>