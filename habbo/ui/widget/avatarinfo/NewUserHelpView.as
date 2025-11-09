package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   
   public class NewUserHelpView extends AvatarContextInfoButtonView
   {
      
      private var _caption:String = "";
      
      public function NewUserHelpView(param1:AvatarInfoWidget)
      {
         super(param1);
         _caption = param1.localization.getLocalization("room.enter.infostand.caption","");
         _SafeStr_9353 = param1.configuration.getInteger("room.enter.infostand.fade.start.delay",5000);
      }
      
      public static function setup(param1:AvatarContextInfoButtonView, param2:int, param3:String, param4:int, param5:int) : void
      {
         AvatarContextInfoButtonView.setup(param1,param2,param3,param4,param5,false);
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         if(!_window)
         {
            _loc1_ = _SafeStr_6541.assets.getAssetByName("new_user_help").content as XML;
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_,0) as _SafeCls_5986;
            if(!_window)
            {
               return;
            }
            var _loc2_:_SafeCls_5959 = _window.findChildByName("help");
            null.caption = _caption;
            _window.invalidate();
         }
         activeView = _window;
      }
      
      public function get widget() : AvatarInfoWidget
      {
         return _SafeStr_6541 as AvatarInfoWidget;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_9353 = "_-G"
 */
