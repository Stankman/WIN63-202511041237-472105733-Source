package com.sulake.habbo.communication.login
{
   public class AvatarData
   {
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_3576:String;
      
      private var _name:String;
      
      private var _SafeStr_3256:String;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _head_figure:String;
      
      private var _last_access:int;
      
      private var _SafeStr_3752:Boolean;
      
      private var _SafeStr_3792:Boolean;
      
      private var _creationTime:String;
      
      public function AvatarData(param1:Object)
      {
         super();
         if(param1 != null)
         {
            _SafeStr_3576 = param1.uniqueId;
            _name = param1.name;
            _SafeStr_3256 = param1.motto;
            _SafeStr_2519 = param1.figureString;
            _SafeStr_2253 = param1.gender;
            _last_access = param1.lastWebAccess;
            _SafeStr_3752 = param1.habboClubMember == "true";
            _SafeStr_3792 = param1.buildersClubMember == "true";
            _creationTime = param1.creationTime;
         }
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
      
      public function get uniqueId() : String
      {
         return _SafeStr_3576;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get motto() : String
      {
         return _SafeStr_3256;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get head_figure() : String
      {
         return _head_figure;
      }
      
      public function get last_access() : int
      {
         return _last_access;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_3256 = "_-w2"
 * @identifier _SafeStr_3576 = "_-dc"
 * @identifier _SafeStr_3752 = "_-9f"
 * @identifier _SafeStr_3792 = "_-oU"
 */
