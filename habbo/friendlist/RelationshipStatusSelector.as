package com.sulake.habbo.friendlist
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Point;
   
   public class RelationshipStatusSelector implements _SafeCls_47
   {
      
      private var _friendList:HabboFriendList;
      
      private var _window:_SafeCls_6057;
      
      private var _SafeStr_3496:int;
      
      private var _disposed:Boolean = false;
      
      public function RelationshipStatusSelector(param1:HabboFriendList)
      {
         super();
         _friendList = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            destroyWindow();
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function appearAt(param1:_SafeCls_5959, param2:_SafeCls_5959) : void
      {
         var _loc3_:Point = new Point();
         param1.getGlobalPosition(_loc3_);
         _window.x = _loc3_.x;
         _window.y = _loc3_.y;
         _window.visible = true;
         _window.activate();
      }
      
      public function disappear() : void
      {
         _window.visible = false;
      }
      
      public function set friendId(param1:int) : void
      {
         _SafeStr_3496 = param1;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_6057(_friendList.windowManager.buildFromXML(XML(_friendList.assets.getAssetByName("relationship_chooser_xml").content)));
         _window.procedure = onWindowEvent;
         _window.visible = false;
      }
      
      private function destroyWindow() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "item_none":
                  _friendList.setRelationshipStatus(_SafeStr_3496,0);
                  break;
               case "item_heart":
                  _friendList.setRelationshipStatus(_SafeStr_3496,1);
                  break;
               case "item_smile":
                  _friendList.setRelationshipStatus(_SafeStr_3496,2);
                  break;
               case "item_bobba":
                  _friendList.setRelationshipStatus(_SafeStr_3496,3);
            }
            _window.visible = false;
         }
         if(param1.type == "WE_UNFOCUSED")
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_3496 = "_-wP"
 */
