package com.sulake.habbo.moderation
{
   import _SafePkg_1374._SafeCls_2046;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class UserInfoFrameCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private var _main:ModerationManager;
      
      private var _SafeStr_2533:int;
      
      private var _frame:_SafeCls_6138;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_8237:UserInfoCtrl;
      
      private var _SafeStr_8855:_SafeCls_2046;
      
      public function UserInfoFrameCtrl(param1:ModerationManager, param2:int, param3:_SafeCls_2046 = null)
      {
         super();
         _main = param1;
         _SafeStr_2533 = param2;
         _SafeStr_8855 = param3;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_6138(_main.getXmlWindow("user_info_frame"));
         _frame.caption = "User Info";
         var _loc1_:_SafeCls_5959 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _SafeStr_8237 = new UserInfoCtrl(_frame,_main,_SafeStr_8855,null,true);
         _SafeStr_8237.load(_frame.content,_SafeStr_2533);
         _frame.visible = true;
      }
      
      public function getType() : int
      {
         return 1;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_2533;
      }
      
      public function getFrame() : _SafeCls_6138
      {
         return _frame;
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         if(_SafeStr_8237 != null)
         {
            _SafeStr_8237.dispose();
            _SafeStr_8237 = null;
         }
         _SafeStr_8855 = null;
         _main = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_8237 = "_-Fu"
 * @identifier _SafeStr_8855 = "_-jZ"
 */
