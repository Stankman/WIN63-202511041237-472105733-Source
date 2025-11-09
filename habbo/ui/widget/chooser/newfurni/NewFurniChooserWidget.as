package com.sulake.habbo.ui.widget.chooser.newfurni
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.chooser.*;
   import com.sulake.habbo.ui.widget.events.RoomWidgetChooserContentEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRequestWidgetMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   
   public class NewFurniChooserWidget extends ChooserWidgetBase
   {
      
      private var _SafeStr_7126:NewFurniView;
      
      private var _items:Array;
      
      private var _SafeStr_8372:Dictionary;
      
      public function NewFurniChooserWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_7126 != null)
         {
            _SafeStr_7126.dispose();
            _SafeStr_7126 = null;
         }
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWCCE_FURNI_CHOOSER_CONTENT",onChooserContent);
         param1.addEventListener("RWCCE_FURNI_CHOOSER_CONTENT_ADD",onChooserContentAdded);
         param1.addEventListener("RWROUE_FURNI_REMOVED",onUpdateFurniChooser);
         param1.addEventListener("RWROUE_FURNI_ADDED",onUpdateFurniChooser);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWCCE_FURNI_CHOOSER_CONTENT",onChooserContent);
         param1.removeEventListener("RWCCE_FURNI_CHOOSER_CONTENT_ADD",onChooserContentAdded);
         param1.removeEventListener("RWROUE_FURNI_REMOVED",onUpdateFurniChooser);
         param1.removeEventListener("RWROUE_FURNI_ADDED",onUpdateFurniChooser);
      }
      
      private function onChooserContent(param1:RoomWidgetChooserContentEvent) : void
      {
         if(param1 == null || param1.items == null)
         {
            return;
         }
         if(_SafeStr_7126 == null)
         {
            _SafeStr_7126 = new NewFurniView(this,"${widget.chooser.furni.title}");
         }
         _items = [];
         _SafeStr_8372 = new Dictionary();
         for each(var _loc2_ in param1.items)
         {
            if(_loc2_.id > 0)
            {
               _items.push(_loc2_);
               _SafeStr_8372[_loc2_.id] = true;
            }
         }
         _items.sortOn(["lowerCaseName","id"],[null,16]);
         _SafeStr_7126.onItemsChanged();
      }
      
      private function onChooserContentAdded(param1:RoomWidgetChooserContentEvent) : void
      {
         if(param1 == null || param1.items == null || _SafeStr_7126 == null || _items == null)
         {
            return;
         }
         var _loc3_:Boolean = false;
         for each(var _loc2_ in param1.items)
         {
            if(_loc2_.id > 0 && !(_loc2_.id in _SafeStr_8372))
            {
               _items.push(_loc2_);
               _SafeStr_8372[_loc2_.id] = true;
               _loc3_ = true;
            }
         }
         if(_loc3_)
         {
            _SafeStr_7126.onItemsChanged();
         }
      }
      
      public function get items() : Array
      {
         return _items;
      }
      
      private function onUpdateFurniChooser(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ChooserItem = null;
         if(_SafeStr_7126 == null || !_SafeStr_7126.isOpen())
         {
            return;
         }
         if(param1.type == "RWROUE_FURNI_REMOVED")
         {
            if(_items != null)
            {
               _loc3_ = 0;
               while(_loc3_ < _items.length)
               {
                  _loc2_ = _items[_loc3_];
                  if(_loc2_.id == param1.id && _loc2_.category == param1.category)
                  {
                     _items.removeAt(_loc3_);
                     delete _SafeStr_8372[_loc2_.id];
                     _SafeStr_7126.onItemsChanged();
                     return;
                  }
                  _loc3_ += 1;
               }
            }
         }
         else if(param1.type == "RWROUE_FURNI_ADDED")
         {
            var _loc4_:RoomWidgetRequestWidgetMessage = new RoomWidgetRequestWidgetMessage("RWRWM_FURNI_CHOOSER_ADD",param1.id,param1.category);
            messageListener.processWidgetMessage(null);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeStr_7126 = "_-NO"
 * @identifier _SafeStr_8372 = "_-L2a"
 */
