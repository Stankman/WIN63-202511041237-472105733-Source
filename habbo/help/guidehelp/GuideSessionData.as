package com.sulake.habbo.help.guidehelp
{
   public class GuideSessionData
   {
      
      public static const ROLE_UNDECIDED:uint = 0;
      
      public static const ROLE_GUIDE:uint = 1;
      
      public static const ROLE_USER:uint = 2;
      
      public static const _SafeStr_10587:int = 0;
      
      public static const _SafeStr_10468:int = 1;
      
      public static const _SafeStr_10879:int = 2;
      
      private var _SafeStr_9192:uint = 0;
      
      private var _SafeStr_7184:String = "";
      
      private var _SafeStr_7722:uint = 0;
      
      private var _SafeStr_9904:String = "";
      
      private var _SafeStr_2533:uint = 0;
      
      private var _userName:String = "";
      
      private var _SafeStr_3257:String = "";
      
      private var _SafeStr_8286:uint = 0;
      
      private var _guideName:String = "";
      
      private var _SafeStr_3619:String = "";
      
      public function GuideSessionData()
      {
         super();
      }
      
      public function isActiveSession() : Boolean
      {
         return isActiveUserSession() || isActiveGuideSession();
      }
      
      public function isActiveUserSession() : Boolean
      {
         return _SafeStr_9192 == 2 && (_SafeStr_7184 == "user_create" || _SafeStr_7184 == "user_pending" || _SafeStr_7184 == "user_ongoing" || _SafeStr_7184 == "user_feedback");
      }
      
      public function isActiveGuideSession() : Boolean
      {
         return _SafeStr_9192 == 1 && (_SafeStr_7184 == "guide_accept" || _SafeStr_7184 == "guide_ongoing" || _SafeStr_7184 == "guide_closed");
      }
      
      public function isOnGoingSession() : Boolean
      {
         return _SafeStr_7184 == "guide_ongoing" || _SafeStr_7184 == "user_ongoing";
      }
      
      public function set role(param1:uint) : void
      {
         _SafeStr_9192 = param1;
      }
      
      public function get activeWindow() : String
      {
         return _SafeStr_7184;
      }
      
      public function set activeWindow(param1:String) : void
      {
         _SafeStr_7184 = param1;
      }
      
      public function get requestType() : uint
      {
         return _SafeStr_7722;
      }
      
      public function set requestType(param1:uint) : void
      {
         _SafeStr_7722 = param1;
      }
      
      public function get requestDescription() : String
      {
         return _SafeStr_9904;
      }
      
      public function set requestDescription(param1:String) : void
      {
         _SafeStr_9904 = param1;
      }
      
      public function get userId() : uint
      {
         return _SafeStr_2533;
      }
      
      public function set userId(param1:uint) : void
      {
         _SafeStr_2533 = param1;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public function get userFigure() : String
      {
         return _SafeStr_3257;
      }
      
      public function set userFigure(param1:String) : void
      {
         _SafeStr_3257 = param1;
      }
      
      public function get guideId() : uint
      {
         return _SafeStr_8286;
      }
      
      public function set guideId(param1:uint) : void
      {
         _SafeStr_8286 = param1;
      }
      
      public function get guideName() : String
      {
         return _guideName;
      }
      
      public function set guideName(param1:String) : void
      {
         _guideName = param1;
      }
      
      public function get guideFigure() : String
      {
         return _SafeStr_3619;
      }
      
      public function set guideFigure(param1:String) : void
      {
         _SafeStr_3619 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_3257 = "_-92s"
 * @identifier _SafeStr_3619 = "_-G2k"
 * @identifier _SafeStr_7184 = "_-fR"
 * @identifier _SafeStr_7722 = "_-9p"
 * @identifier _SafeStr_8286 = "_-32y"
 * @identifier _SafeStr_9192 = "_-H6"
 * @identifier _SafeStr_9904 = "_-25"
 * @identifier _SafeStr_10468 = "_-K2y"
 * @identifier _SafeStr_10587 = "_-11O"
 * @identifier _SafeStr_10879 = "_-E2a"
 */
