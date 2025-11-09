package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.sound.ISongInfo;
   import flash.geom.ColorTransform;
   
   public class PlayListEditorItemListView
   {
      
      private var _SafeStr_7730:IItemListWindow;
      
      private var _items:Array;
      
      private var _SafeStr_6541:PlayListEditorWidget;
      
      private var _SafeStr_6660:PlayListEditorItem;
      
      private var _SafeStr_7656:int = -1;
      
      private var _SafeStr_8061:int = -1;
      
      public function PlayListEditorItemListView(param1:PlayListEditorWidget, param2:IItemListWindow)
      {
         super();
         _SafeStr_7730 = param2;
         _SafeStr_6541 = param1;
         _SafeStr_6660 = null;
      }
      
      public function get selectedItemIndex() : int
      {
         return _SafeStr_7656;
      }
      
      public function destroy() : void
      {
         if(_SafeStr_7730 == null)
         {
            return;
         }
         _SafeStr_7730.destroyListItems();
      }
      
      public function refresh(param1:Array, param2:int) : void
      {
         if(_SafeStr_7730 == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         _SafeStr_8061 = -1;
         _items = [];
         _SafeStr_7730.destroyListItems();
         for each(var _loc6_ in param1)
         {
            var _loc3_:String = _loc6_.name;
            var _loc7_:String = _loc6_.creator;
            var _loc5_:ColorTransform = _SafeStr_6541.getDiskColorTransformFromSongData(_loc6_.songData);
            var _loc4_:PlayListEditorItem = new PlayListEditorItem(_SafeStr_6541,null,null,null);
            _loc4_.window.procedure = itemEventProc;
            null.removeButton.procedure = itemEventProc;
            _SafeStr_7730.addListItem(null.window);
            _items.push(null);
         }
         setItemIndexPlaying(param2);
      }
      
      public function setItemIndexPlaying(param1:int) : void
      {
         var _loc2_:PlayListEditorItem = null;
         if(_items == null)
         {
            return;
         }
         if(param1 < 0)
         {
            for each(var _loc3_ in _items)
            {
               _loc3_.setIconState("PLEI_ICON_STATE_NORMAL");
            }
            return;
         }
         if(param1 >= _items.length)
         {
            return;
         }
         if(_SafeStr_8061 >= 0 && _SafeStr_8061 < _items.length)
         {
            _loc2_ = _items[_SafeStr_8061] as PlayListEditorItem;
            _loc2_.setIconState("PLEI_ICON_STATE_NORMAL");
         }
         _loc2_ = _items[param1] as PlayListEditorItem;
         _loc2_.setIconState("PLEI_ICON_STATE_PLAYING");
         _SafeStr_8061 = param1;
      }
      
      public function deselectAny() : void
      {
         if(_SafeStr_6660 != null)
         {
            _SafeStr_6660.deselect();
            _SafeStr_6660 = null;
            _SafeStr_7656 = -1;
         }
      }
      
      private function itemEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:int = 0;
         var _loc3_:* = param1.type == "WME_DOUBLE_CLICK";
         if(param1.type == "WME_CLICK" || _loc3_)
         {
            if(param2.name == "button_remove_from_playlist" || _loc3_)
            {
               if(_SafeStr_6660 != null)
               {
                  _SafeStr_6660.deselect();
               }
               if(_SafeStr_7656 > -1)
               {
                  _SafeStr_6541.sendRemoveFromPlayListMessage(_SafeStr_7656);
               }
               _SafeStr_6660 = null;
               _SafeStr_7656 = -1;
            }
            else
            {
               if(_SafeStr_6660 != null)
               {
                  _SafeStr_6660.deselect();
               }
               _loc4_ = _SafeStr_7730.getListItemIndex(param1.window);
               if(_loc4_ != -1)
               {
                  _SafeStr_7656 = _loc4_;
                  _SafeStr_6660 = _items[_loc4_];
                  _SafeStr_6660.select();
                  if(param2.name == "button_remove_from_playlist")
                  {
                     _SafeStr_6541.sendRemoveFromPlayListMessage(_loc4_);
                  }
                  if(_SafeStr_6541.mainWindowHandler != null)
                  {
                     _SafeStr_6541.mainWindowHandler.musicInventoryView.deselectAny();
                  }
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6660 = "_-jt"
 * @identifier _SafeStr_7656 = "_-92I"
 * @identifier _SafeStr_7730 = "_-M2j"
 * @identifier _SafeStr_8061 = "_-M2D"
 */
