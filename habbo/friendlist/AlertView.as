package com.sulake.habbo.friendlist
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class AlertView implements _SafeCls_47
   {
      
      private static var _SafeStr_7910:Dictionary = new Dictionary();
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_7078:_SafeCls_6138;
      
      private var _xmlFileName:String;
      
      private var _SafeStr_2752:String;
      
      private var _disposed:Boolean;
      
      public function AlertView(param1:HabboFriendList, param2:String, param3:String = null)
      {
         super();
         _friendList = param1;
         _xmlFileName = param2;
         _SafeStr_2752 = param3;
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_6138 = _SafeCls_6138(_SafeStr_7910[_xmlFileName]);
         if(_loc1_ != null)
         {
            _loc1_.dispose();
         }
         _SafeStr_7078 = getAlert();
         if(_SafeStr_2752 != null)
         {
            _SafeStr_7078.caption = _SafeStr_2752;
         }
         setupContent(_SafeStr_7078.content);
         var _loc2_:Rectangle = Util.getLocationRelativeTo(_friendList.view.mainWindow,_SafeStr_7078.width,_SafeStr_7078.height);
         _SafeStr_7078.x = _loc2_.x;
         _SafeStr_7078.y = _loc2_.y;
         _SafeStr_7910[_xmlFileName] = _SafeStr_7078;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_7078 != null)
         {
            _SafeStr_7078.destroy();
            _SafeStr_7078 = null;
         }
         _friendList = null;
      }
      
      internal function setupContent(param1:_SafeCls_5986) : void
      {
      }
      
      internal function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function getAlert() : _SafeCls_6138
      {
         var _loc1_:_SafeCls_6138 = _SafeCls_6138(_friendList.getXmlWindow(this._xmlFileName));
         var _loc2_:_SafeCls_5959 = _loc1_.findChildByTag("close");
         _loc2_.procedure = onClose;
         return _loc1_;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get friendList() : HabboFriendList
      {
         return _friendList;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_7078 = "_-11g"
 * @identifier _SafeStr_7910 = "_-L2f"
 */
