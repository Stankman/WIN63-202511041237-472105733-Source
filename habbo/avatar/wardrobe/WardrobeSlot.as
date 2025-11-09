package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.IOutfit;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   
   public class WardrobeSlot implements IOutfit, _SafeCls_4502
   {
      
      private var _SafeStr_2452:HabboAvatarEditor;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_3535:Boolean;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_7085:_SafeCls_6139;
      
      private var _SafeStr_3258:int;
      
      private var _SafeStr_2472:Boolean;
      
      public function WardrobeSlot(param1:_SafeCls_5959, param2:HabboAvatarEditor, param3:int, param4:Boolean, param5:String = null, param6:String = null)
      {
         super();
         _SafeStr_2452 = param2;
         _SafeStr_3258 = param3;
         createView(param1);
         update(param5,param6,param4);
      }
      
      public function get id() : int
      {
         return _SafeStr_3258;
      }
      
      public function update(param1:String, param2:String, param3:Boolean) : void
      {
         switch(param2)
         {
            case "M":
            case "m":
            case "M":
               param2 = "M";
               break;
            case "F":
            case "f":
            case "F":
               param2 = "F";
         }
         _SafeStr_2519 = param1;
         _SafeStr_2253 = param2;
         _SafeStr_3535 = param3;
         updateView();
      }
      
      private function createView(param1:_SafeCls_5959) : void
      {
         _SafeStr_6543 = param1.clone() as _SafeCls_5986;
         _SafeStr_6543.procedure = eventHandler;
         _SafeStr_6543.visible = false;
         _SafeStr_7085 = _SafeStr_6543.findChildByName("image") as _SafeCls_6139;
      }
      
      public function dispose() : void
      {
         _SafeStr_2452 = null;
         _SafeStr_2519 = null;
         _SafeStr_2253 = null;
         _SafeStr_7085 = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function updateView() : void
      {
         var _loc1_:BitmapData = null;
         var _loc5_:_SafeCls_5991 = null;
         var _loc9_:BitmapDataAsset = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:Boolean = true;
         var _loc6_:Boolean = _SafeStr_2452.manager.getBoolean("zoom.enabled");
         if(_SafeStr_2519 && _SafeStr_3535)
         {
            _loc5_ = _SafeStr_2452.manager.avatarRenderManager.createAvatarImage(figure,_loc6_ ? "h" : "sh",_SafeStr_2253,this);
            if(_loc5_)
            {
               _loc5_.setDirection("full",4);
               _loc1_ = _loc5_.getCroppedImage("full",_loc6_ ? 0.5 : 1);
               _loc5_.dispose();
            }
         }
         else
         {
            _loc9_ = _SafeStr_2452.manager.windowManager.assets.getAssetByName("avatar_editor_wardrobe_empty_slot") as BitmapDataAsset;
            if(_loc9_)
            {
               _loc1_ = _loc9_.content as BitmapData;
               _loc8_ = false;
            }
         }
         if(!_loc1_)
         {
            return;
         }
         if(_SafeStr_7085)
         {
            if(_SafeStr_7085.bitmap)
            {
               _SafeStr_7085.bitmap.dispose();
            }
            _SafeStr_7085.bitmap = new BitmapData(_SafeStr_7085.width,_SafeStr_7085.height,true,0);
            _loc3_ = (_SafeStr_7085.width - _loc1_.width) / 2;
            _loc4_ = (_SafeStr_7085.height - _loc1_.height) / 2;
            _SafeStr_7085.bitmap.draw(_loc1_,new Matrix(1,0,0,1,_loc3_,_loc4_));
         }
         if(_loc8_)
         {
            _loc1_.dispose();
         }
         var _loc7_:_SafeCls_6112 = _SafeStr_6543.findChildByName("set_button") as _SafeCls_6112;
         if(_loc7_)
         {
            _loc7_.visible = _SafeStr_3535;
         }
         var _loc2_:_SafeCls_6112 = _SafeStr_6543.findChildByName("get_button") as _SafeCls_6112;
         if(_loc2_)
         {
            _loc2_.visible = _SafeStr_3535 && _SafeStr_2519 != null;
         }
      }
      
      private function eventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(!_SafeStr_2452.verifyClubLevel())
         {
            return;
         }
         switch(param2.name)
         {
            case "set_button":
               _SafeStr_2519 = _SafeStr_2452.figureData.getFigureString();
               _SafeStr_2253 = _SafeStr_2452.gender;
               _SafeStr_2452.handler.saveWardrobeOutfit(_SafeStr_3258,this);
               updateView();
               break;
            case "get_button":
            case "get_figure":
               if(_SafeStr_2519)
               {
                  _SafeStr_2452.setNftOutfit(null);
                  _SafeStr_2452.loadAvatarInEditor(_SafeStr_2519,_SafeStr_2253,_SafeStr_2452.clubMemberLevel);
               }
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         updateView();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_3258 = "_-O1C"
 * @identifier _SafeStr_3535 = "_-X1s"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7085 = "_-u1p"
 */
