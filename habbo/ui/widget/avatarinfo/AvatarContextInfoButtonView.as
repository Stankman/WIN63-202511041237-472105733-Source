package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendlist._SafeCls_6134;
   import com.sulake.habbo.ui.widget.contextmenu.ButtonMenuView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_6004;
   import flash.geom.Rectangle;
   
   public class AvatarContextInfoButtonView extends ButtonMenuView
   {
      
      protected var _SafeStr_2533:int;
      
      protected var _userName:String;
      
      protected var _SafeStr_3373:int;
      
      protected var _SafeStr_9077:Boolean;
      
      protected var _SafeStr_2934:int;
      
      public function AvatarContextInfoButtonView(param1:_SafeCls_6004)
      {
         super(param1);
      }
      
      public static function setup(param1:AvatarContextInfoButtonView, param2:int, param3:String, param4:int, param5:int, param6:Boolean = false, param7:Boolean = false) : void
      {
         param1._SafeStr_2533 = param2;
         param1._userName = param3;
         param1._SafeStr_3373 = param5;
         param1._SafeStr_2934 = param4;
         param1._SafeStr_9077 = param6;
         param1._SafeStr_6705 = param7;
         setupContext(param1);
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userType() : int
      {
         return _SafeStr_3373;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_2934;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_9077;
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         var _loc3_:_SafeCls_5959 = null;
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         if(!_window)
         {
            _loc1_ = _SafeStr_6541.assets.getAssetByName("avatar_info_widget").content as XML;
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_,0) as _SafeCls_5986;
            if(!_window)
            {
               return;
            }
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("name");
         _loc2_.caption = _userName;
         updateRelationshipStatus();
         if(!_SafeStr_9077)
         {
            _window.findChildByName("change_name_container").visible = false;
            _window.height = 39;
         }
         else
         {
            _loc3_ = _window.findChildByName("change_name_container");
            _loc3_.visible = true;
            _window.height = 39 + _loc3_.height;
            addMouseClickListener(_window.findChildByName("change_name_container"),clickHandler);
         }
         activeView = _window;
      }
      
      override protected function getOffset(param1:Rectangle) : int
      {
         var _loc2_:int = -_SafeStr_6622.height;
         if(_SafeStr_3373 == 1 || _SafeStr_3373 == 3 || _SafeStr_3373 == 4)
         {
            _loc2_ += param1.height > 50 ? 25 : 0;
         }
         else
         {
            _loc2_ -= 4;
         }
         return _loc2_;
      }
      
      protected function updateRelationshipStatus() : void
      {
         var _loc1_:IStaticBitmapWrapperWindow = null;
         if(_SafeStr_6541 && _SafeStr_6541.friendList)
         {
            _loc1_ = IStaticBitmapWrapperWindow(_window.findChildByName("relationship_status"));
            _loc1_.assetUri = "relationship_status_" + _SafeCls_6134.statusAsString(_SafeStr_6541.friendList.getRelationshipStatus(userId));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6004 = "_-xS"
 * @identifier _SafeCls_6134 = "_-4A"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2934 = "_-U16"
 * @identifier _SafeStr_3373 = "_-D1G"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6622 = "_-N1p"
 * @identifier _SafeStr_6705 = "_-u15"
 * @identifier _SafeStr_9077 = "_-dV"
 */
