package com.sulake.habbo.notifications.feed
{
   public class FeedSettings
   {
      
      public static const _SafeStr_10746:int = 0;
      
      public static const _SafeStr_10407:int = 1;
      
      public static const _SafeStr_10453:int = 2;
      
      public static const _SafeStr_10521:int = 3;
      
      public static const FEED_CATEGORY_ME:int = 0;
      
      public static const _SafeStr_10491:int = 1;
      
      public static const FEED_CATEGORY_HOTEL:int = 2;
      
      private var _SafeStr_9883:NotificationController;
      
      private var _SafeStr_7865:Vector.<int>;
      
      public function FeedSettings(param1:NotificationController)
      {
         super();
         _SafeStr_7865 = new Vector.<int>();
         _SafeStr_7865.push(1);
         _SafeStr_7865.push(0);
         _SafeStr_7865.push(2);
      }
      
      public function dispose() : void
      {
         _SafeStr_9883 = null;
         _SafeStr_7865 = null;
      }
      
      public function getVisibleFeedCategories() : Vector.<int>
      {
         return _SafeStr_7865;
      }
      
      public function toggleVisibleFeedCategory(param1:int) : void
      {
         _SafeStr_9883.updateFeedCategoryFiltering();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7865 = "_-O2l"
 * @identifier _SafeStr_9883 = "_-nP"
 * @identifier _SafeStr_10407 = "_-md"
 * @identifier _SafeStr_10453 = "_-jQ"
 * @identifier _SafeStr_10491 = "_-Wx"
 * @identifier _SafeStr_10521 = "_-O1j"
 * @identifier _SafeStr_10746 = "_-312"
 */
