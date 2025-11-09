package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   
   public class _SafeCls_6505
   {
      
      public static const CAPTION:String = "caption";
      
      public static const TITLE:String = "title";
      
      public static const _SafeStr_10487:String = "subcaption";
      
      public static const BODYTEXT:String = "bodytext";
      
      public static const SPACING:String = "spacing";
      
      public static const CATALOGBUTTON:String = "catalogbutton";
      
      public static const PROMOTEDROOMBUTTON:String = "promotedroombutton";
      
      public static const LINK:String = "link";
      
      public static const _SafeStr_11003:String = "gotoroombutton";
      
      public static const REQUESTBADGEBUTTON:String = "requestbadgebutton";
      
      public static const REQUESTBADGEBUTTONSECOND:String = "requestbadgebuttonsecond";
      
      public static const REQUESTBADGEBUTTONTHIRD:String = "requestbadgebuttonthird";
      
      public static const REQUESTBADGEBUTTONFOURTH:String = "requestbadgebuttonfourth";
      
      public static const REQUESTBADGEBUTTONFIFTH:String = "requestbadgebuttonfifth";
      
      public static const CREDITHABBLETBUTTON:String = "credithabbletbutton";
      
      public static const COMMUNITYGOALTIMER:String = "communitygoaltimer";
      
      public static const CUSTOMTIMER:String = "customtimer";
      
      public static const _SafeStr_10748:String = "gotohomeroombutton";
      
      public static const _SafeStr_10308:String = "gotocompetitionroombutton";
      
      public static const REWARDBADGE:String = "rewardbadge";
      
      public static const IMAGE:String = "image";
      
      public static const SUBMITCOMPETITIONROOM:String = "submitcompetitionroom";
      
      public static const CONCURRENTUSERSMETER:String = "concurrentusersmeter";
      
      public static const CONCURRENTUSERSINFO:String = "concurrentusersinfo";
      
      public static const DAILYQUEST:String = "dailyquest";
      
      public static const _SafeStr_10884:String = "buyvipbutton";
      
      public static const COMMUNITYGOALSCORE:String = "communitygoalscore";
      
      public static const INTERNAL_LINK_BUTTON:String = "internallinkbutton";
      
      public function _SafeCls_6505()
      {
         super();
      }
      
      public static function createHandler(param1:String) : IElementHandler
      {
         switch(param1)
         {
            case "caption":
            case "subcaption":
            case "bodytext":
               return new _SafeCls_6520();
            case "title":
               return new TitleElementHandler();
            case "spacing":
               return new _SafeCls_6525();
            case "catalogbutton":
               return new CatalogButtonElementHandler();
            case "promotedroombutton":
               return new _SafeCls_6536();
            case "link":
               return new _SafeCls_6528();
            case "gotoroombutton":
               return new _SafeCls_6535();
            case "requestbadgebutton":
            case "requestbadgebuttonsecond":
            case "requestbadgebuttonthird":
            case "requestbadgebuttonfourth":
            case "requestbadgebuttonfifth":
               return new _SafeCls_6531();
            case "credithabbletbutton":
               return new _SafeCls_6523();
            case "communitygoaltimer":
               return new _SafeCls_6532();
            case "customtimer":
               return new _SafeCls_6530();
            case "gotohomeroombutton":
               return new _SafeCls_6524();
            case "gotocompetitionroombutton":
               return new _SafeCls_6533();
            case "rewardbadge":
               return new _SafeCls_6521();
            case "image":
               return new _SafeCls_6539();
            case "submitcompetitionroom":
               return new _SafeCls_6537();
            case "concurrentusersmeter":
               return new _SafeCls_6540();
            case "concurrentusersinfo":
               return new ConcurrentUsersInfoElementHandler();
            case "dailyquest":
               return new _SafeCls_6534();
            case "buyvipbutton":
               return new _SafeCls_6538();
            case "communitygoalscore":
               return new _SafeCls_6526();
            case "internallinkbutton":
               return new _SafeCls_6527();
            default:
               return null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6505 = "_-1B"
 * @identifier _SafeCls_6520 = "_-hd"
 * @identifier _SafeCls_6521 = "_-S1v"
 * @identifier _SafeCls_6523 = "_-AL"
 * @identifier _SafeCls_6524 = "_-Ia"
 * @identifier _SafeCls_6525 = "_-in"
 * @identifier _SafeCls_6526 = "_-516"
 * @identifier _SafeCls_6527 = "_-C20"
 * @identifier _SafeCls_6528 = "_-n1F"
 * @identifier _SafeCls_6530 = "_-71p"
 * @identifier _SafeCls_6531 = "_-S"
 * @identifier _SafeCls_6532 = "_-wr"
 * @identifier _SafeCls_6533 = "_-O1o"
 * @identifier _SafeCls_6534 = "_-k1X"
 * @identifier _SafeCls_6535 = "_-e1M"
 * @identifier _SafeCls_6536 = "_-O7"
 * @identifier _SafeCls_6537 = "_-E1x"
 * @identifier _SafeCls_6538 = "_-k1z"
 * @identifier _SafeCls_6539 = "_-I2"
 * @identifier _SafeCls_6540 = "_-p1X"
 * @identifier _SafeStr_10308 = "_-rx"
 * @identifier _SafeStr_10487 = "_-w1F"
 * @identifier _SafeStr_10748 = "_-6b"
 * @identifier _SafeStr_10884 = "_-O2U"
 * @identifier _SafeStr_11003 = "_-iH"
 */
