package com.sulake.habbo.sound.music
{
   import _SafePkg_525._SafeCls_1967;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_5988;
   
   public class SongDataEntry extends _SafeCls_1967 implements ISongInfo
   {
      
      private var _soundObject:_SafeCls_5988 = null;
      
      private var _SafeStr_3004:String = "";
      
      private var _SafeStr_9739:int = -1;
      
      public function SongDataEntry(param1:int, param2:int, param3:String, param4:String, param5:_SafeCls_5988)
      {
         _soundObject = param5;
         super(param1,param2,param3,param4);
      }
      
      override public function get id() : int
      {
         return _SafeStr_2600;
      }
      
      override public function get length() : int
      {
         return _SafeStr_3169;
      }
      
      override public function get name() : String
      {
         return _songName;
      }
      
      override public function get creator() : String
      {
         return _SafeStr_3187;
      }
      
      public function get loaded() : Boolean
      {
         return _soundObject?.ready;
      }
      
      public function get soundObject() : _SafeCls_5988
      {
         return _soundObject;
      }
      
      public function get songData() : String
      {
         return _SafeStr_3004;
      }
      
      public function get diskId() : int
      {
         return _SafeStr_9739;
      }
      
      public function set soundObject(param1:_SafeCls_5988) : void
      {
         _soundObject = param1;
      }
      
      public function set songData(param1:String) : void
      {
         _SafeStr_3004 = param1;
      }
      
      public function set diskId(param1:int) : void
      {
         _SafeStr_9739 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1967 = "_-b1G"
 * @identifier _SafeCls_5988 = "_-SY"
 * @identifier _SafePkg_525 = "_-J1Z"
 * @identifier _SafeStr_2600 = "_-52B"
 * @identifier _SafeStr_3004 = "_-64"
 * @identifier _SafeStr_3169 = "_-KC"
 * @identifier _SafeStr_3187 = "_-GM"
 * @identifier _SafeStr_9739 = "_-RL"
 */
