package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_6030;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import flash.geom.ColorTransform;
   
   public class MusicInventoryGridView
   {
      
      private var _SafeStr_6891:_SafeCls_6030;
      
      private var _SafeStr_7482:IItemGridWindow;
      
      private var _items:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_6541:PlayListEditorWidget;
      
      private var _SafeStr_6660:MusicInventoryGridItem;
      
      public function MusicInventoryGridView(param1:PlayListEditorWidget, param2:IItemGridWindow, param3:_SafeCls_6030)
      {
         super();
         _SafeStr_6891 = param3;
         _SafeStr_7482 = param2;
         _SafeStr_6541 = param1;
         _SafeStr_6660 = null;
         _SafeStr_6891.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
      }
      
      public function get itemCount() : int
      {
         return _items.length;
      }
      
      public function destroy() : void
      {
         if(_SafeStr_7482 != null)
         {
            _SafeStr_7482.destroyGridItems();
            _SafeStr_7482 = null;
         }
         if(_SafeStr_6891 != null)
         {
            if(_SafeStr_6891.events != null)
            {
               _SafeStr_6891.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
            }
            _SafeStr_6891 = null;
         }
         if(_items)
         {
            _items.reset();
            _items = null;
         }
         _SafeStr_6660 = null;
         _SafeStr_6541 = null;
      }
      
      public function refresh() : void
      {
         if(_SafeStr_7482 == null)
         {
            return;
         }
         _SafeStr_7482.removeGridItems();
         var _loc8_:_SafeCls_58 = _items;
         var _loc2_:_SafeCls_58 = new _SafeCls_58();
         var _loc5_:Array = _loc8_.getKeys();
         _items = new _SafeCls_58();
         var _loc6_:int = _SafeStr_6891.getSongDiskInventorySize();
         var _loc4_:int = 0;
         while(0 < _loc6_)
         {
            var _loc9_:int = _SafeStr_6891.getSongDiskInventoryDiskId(0);
            var _loc11_:int = _SafeStr_6891.getSongDiskInventorySongId(0);
            var _loc12_:ISongInfo = _SafeStr_6891.getSongInfo(0);
            var _loc1_:String = null;
            var _loc13_:ColorTransform = null;
            if(_loc5_.indexOf(0) == -1)
            {
               var _loc3_:MusicInventoryGridItem = new MusicInventoryGridItem(_SafeStr_6541,0,0,null,null);
            }
            else
            {
               _loc3_ = _loc8_[0];
               _loc5_.splice(_loc5_.indexOf(0),1);
            }
            null.window.procedure = gridItemEventProc;
            null.toPlayListButton.procedure = gridItemEventProc;
            _SafeStr_7482.addGridItem(null.window);
            _items.add(0,null);
            _loc4_++;
         }
         for each(var _loc10_ in _loc5_)
         {
            var _loc7_:MusicInventoryGridItem = _loc8_[_loc10_];
            _loc7_.destroy();
            _loc8_.remove(_loc10_);
         }
      }
      
      public function setPreviewIconToPause() : void
      {
         if(_SafeStr_6660 != null)
         {
            _SafeStr_6660.playButtonState = 1;
         }
      }
      
      public function setPreviewIconToPlay() : void
      {
         if(_SafeStr_6660 != null)
         {
            _SafeStr_6660.playButtonState = 0;
         }
      }
      
      public function deselectAny() : void
      {
         if(_SafeStr_6660 != null)
         {
            _SafeStr_6660.deselect();
            _SafeStr_6660 = null;
         }
      }
      
      private function gridItemEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:int = 0;
         var _loc5_:MusicInventoryGridItem = null;
         var _loc3_:* = param1.type == "WME_DOUBLE_CLICK";
         if(param1.type == "WME_CLICK" || _loc3_)
         {
            if(param2.name == "button_to_playlist" || _loc3_)
            {
               if(_SafeStr_6660 != null)
               {
                  _SafeStr_6660.deselect();
                  stopPreview();
                  _SafeStr_6541.sendAddToPlayListMessage(_SafeStr_6660.diskId);
                  _SafeStr_6660 = null;
               }
            }
            else if(param2.name == "button_play_pause")
            {
               if(_SafeStr_6660.playButtonState == 0)
               {
                  _SafeStr_6660.playButtonState = 2;
                  _SafeStr_6541.playUserSong(_SafeStr_6660.songId);
               }
               else
               {
                  stopPreview();
               }
            }
            else
            {
               _loc4_ = _SafeStr_7482.getGridItemIndex(param1.window);
               if(_loc4_ != -1)
               {
                  _loc5_ = _items.getWithIndex(_loc4_);
                  if(_loc5_ != _SafeStr_6660)
                  {
                     if(_SafeStr_6660 != null)
                     {
                        _SafeStr_6660.deselect();
                     }
                     _SafeStr_6660 = _loc5_;
                     _SafeStr_6660.select();
                     stopPreview();
                  }
                  if(_SafeStr_6541.mainWindowHandler != null)
                  {
                     _SafeStr_6541.mainWindowHandler.playListEditorView.deselectAny();
                  }
               }
            }
         }
      }
      
      private function stopPreview() : void
      {
         _SafeStr_6541.stopUserSong();
         setPreviewIconToPlay();
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         if(_SafeStr_6891 != null)
         {
            var _loc4_:ISongInfo = _SafeStr_6891.getSongInfo(param1.id);
            if(_loc4_ != null)
            {
               var _loc2_:String = null.name;
               var _loc5_:ColorTransform = _SafeStr_6541.getDiskColorTransformFromSongData(null.songData);
               var _loc3_:MusicInventoryGridItem = _items[param1.id];
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6030 = "_-xt"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6660 = "_-jt"
 * @identifier _SafeStr_6891 = "_-22Z"
 * @identifier _SafeStr_7482 = "_-N1g"
 */
