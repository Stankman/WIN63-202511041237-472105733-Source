package com.sulake.habbo.ui.widget.avatarinfo
{
   public class UserNameView extends AvatarContextInfoView
   {
      
      public static const DEFAULT_BG_COLOR:uint = 4288528218;
      
      public static const DEFAULT_FADE_DELAY_MS:int = 8000;
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_9210:Boolean;
      
      public function UserNameView(param1:AvatarInfoWidget, param2:Boolean = false)
      {
         super(param1);
         _SafeStr_9210 = param2;
      }
      
      public static function setup(param1:UserNameView, param2:int, param3:String, param4:int, param5:int, param6:int, param7:uint = 4288528218, param8:int = 8000) : void
      {
         param1._SafeStr_2599 = param6;
         param1._SafeStr_9353 = param8;
         AvatarContextInfoView.setup(param1,param2,param3,param4,param5,false);
         param1._window.color = param7;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get isGameRoomMode() : Boolean
      {
         return _SafeStr_9210;
      }
      
      override public function get maximumBlend() : Number
      {
         if(_SafeStr_9210)
         {
            return 0.75;
         }
         return super.maximumBlend;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_9210 = "_-12c"
 * @identifier _SafeStr_9353 = "_-G"
 */
