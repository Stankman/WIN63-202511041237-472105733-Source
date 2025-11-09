package com.sulake.habbo.avatar.animation
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar.AvatarStructure;
   import com.sulake.habbo.avatar.actions._SafeCls_6207;
   
   public class Animation implements _SafeCls_6183
   {
      
      private static const _SafeStr_9231:Array = [];
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_2525:String;
      
      private var _SafeStr_6788:Array = [];
      
      private var _SafeStr_9379:Vector.<ISpriteDataContainer>;
      
      private var _SafeStr_9340:AvatarDataContainer;
      
      private var _SafeStr_9138:DirectionDataContainer;
      
      private var _SafeStr_8812:Array;
      
      private var _SafeStr_7309:Array;
      
      private var _overriddenActions:_SafeCls_58;
      
      private var _overrideFrames:_SafeCls_58;
      
      private var _SafeStr_8718:Boolean;
      
      public function Animation(param1:AvatarStructure, param2:XML)
      {
         super();
         _SafeStr_2485 = String(param2.@name);
         if(param2.hasOwnProperty("@desc"))
         {
            _SafeStr_2525 = String(param2.@desc);
         }
         else
         {
            _SafeStr_2525 = _SafeStr_2485;
         }
         if(param2.hasOwnProperty("@resetOnToggle"))
         {
            _SafeStr_8718 = Boolean(param2.@resetOnToggle);
         }
         else
         {
            _SafeStr_8718 = false;
         }
         if(param2.hasOwnProperty("sprite"))
         {
            _SafeStr_9379 = new Vector.<ISpriteDataContainer>();
            for each(var _loc6_ in param2.sprite)
            {
               _SafeStr_9379.push(new SpriteDataContainer(this as _SafeCls_6183,_loc6_));
            }
         }
         if(param2.hasOwnProperty("avatar"))
         {
            _SafeStr_9340 = new AvatarDataContainer(param2.avatar[0]);
         }
         if(param2.hasOwnProperty("direction"))
         {
            _SafeStr_9138 = new DirectionDataContainer(param2.direction[0]);
         }
         if(param2.hasOwnProperty("remove"))
         {
            _SafeStr_8812 = [];
            for each(var _loc8_ in param2.remove)
            {
               _SafeStr_8812.push(String(_loc8_.@id));
            }
         }
         if(param2.hasOwnProperty("add"))
         {
            _SafeStr_7309 = [];
            for each(var _loc9_ in param2.add)
            {
               _SafeStr_7309.push(new AddDataContainer(_loc9_));
            }
         }
         if(param2.hasOwnProperty("override"))
         {
            _overrideFrames = new _SafeCls_58();
            _overriddenActions = new _SafeCls_58();
            for each(var _loc4_ in param2._SafeStr_10411)
            {
               var _loc5_:String = _loc4_.@name;
               var _loc7_:String = _loc4_.@_SafeStr_10411;
               _overriddenActions.add(null,null);
               var _loc3_:Array = [];
               parseFrames(null,_loc4_.frame,param1);
               _overrideFrames.add(null,null);
            }
         }
         parseFrames(_SafeStr_6788,param2.frame,param1);
      }
      
      private function parseFrames(param1:Array, param2:XMLList, param3:AvatarStructure) : void
      {
         var _loc5_:Array = null;
         var _loc10_:_SafeCls_6207 = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc12_:AnimationLayerData = null;
         var _loc8_:AnimationLayerData = null;
         for each(var _loc11_ in param2)
         {
            _loc6_ = 1;
            if(_loc11_.@repeats > 1)
            {
               _loc6_ = int(_loc11_.@repeats);
            }
            _loc4_ = 0;
            while(_loc4_ < _loc6_)
            {
               _loc5_ = [];
               for each(var _loc9_ in _loc11_.bodypart)
               {
                  _loc10_ = param3.getActionDefinition(String(_loc9_.@action));
                  _loc12_ = new AnimationLayerData(_loc9_,"bodypart",_loc10_);
                  _loc5_.push(_loc12_);
               }
               for each(var _loc7_ in _loc11_.fx)
               {
                  _loc10_ = param3.getActionDefinition(String(_loc7_.@action));
                  _loc8_ = new AnimationLayerData(_loc7_,"fx",_loc10_);
                  _loc5_.push(_loc8_);
                  if(_loc10_ != null)
                  {
                  }
               }
               param1.push(_loc5_);
               _loc4_++;
            }
         }
      }
      
      public function frameCount(param1:String = null) : int
      {
         if(!param1)
         {
            return _SafeStr_6788.length;
         }
         if(_overrideFrames)
         {
            var _loc2_:Array = _overrideFrames.getValue(param1);
         }
         return 0;
      }
      
      public function hasOverriddenActions() : Boolean
      {
         if(!_overriddenActions)
         {
            return false;
         }
         return _overriddenActions.length > 0;
      }
      
      public function overriddenActionNames() : Array
      {
         if(!_overriddenActions)
         {
            return null;
         }
         return _overriddenActions.getKeys();
      }
      
      public function overridingAction(param1:String) : String
      {
         if(!_overriddenActions)
         {
            return null;
         }
         return _overriddenActions.getValue(param1);
      }
      
      private function getFrame(param1:int, param2:String = null) : Array
      {
         var _loc3_:Array = null;
         var _loc4_:Array = [];
         if(!param2)
         {
            if(_SafeStr_6788.length > 0)
            {
               _loc4_ = _SafeStr_6788[param1 % _SafeStr_6788.length];
            }
         }
         else
         {
            _loc3_ = _overrideFrames.getValue(param2) as Array;
            if(_loc3_ && _loc3_.length > 0)
            {
               _loc4_ = _loc3_[param1 % _loc3_.length];
            }
         }
         return _loc4_;
      }
      
      public function getAnimatedBodyPartIds(param1:int, param2:String = null) : Array
      {
         var _loc4_:Array = [];
         for each(var _loc3_ in getFrame(param1,param2))
         {
            if(_loc3_.type == "bodypart")
            {
               _loc4_.push(_loc3_.id);
            }
            else if(_loc3_.type == "fx")
            {
               if(_SafeStr_7309)
               {
                  for each(var _loc5_ in _SafeStr_7309)
                  {
                     if(_loc5_.id == _loc3_.id)
                     {
                        _loc4_.push(_loc5_.align);
                     }
                  }
               }
            }
         }
         return _loc4_;
      }
      
      public function getLayerData(param1:int, param2:String, param3:String = null) : AnimationLayerData
      {
         for each(var _loc4_ in getFrame(param1,param3))
         {
            if(_loc4_.id == param2)
            {
               return _loc4_ as AnimationLayerData;
            }
            if(_loc4_.type == "fx")
            {
               for each(var _loc5_ in _SafeStr_7309)
               {
                  if(_loc5_.align == param2 && _loc5_.id == _loc4_.id)
                  {
                     return _loc4_ as AnimationLayerData;
                  }
               }
            }
         }
         return null;
      }
      
      public function hasAvatarData() : Boolean
      {
         return _SafeStr_9340 != null;
      }
      
      public function hasDirectionData() : Boolean
      {
         return _SafeStr_9138 != null;
      }
      
      public function hasAddData() : Boolean
      {
         return _SafeStr_7309 != null;
      }
      
      public function getAddData(param1:String) : AddDataContainer
      {
         if(_SafeStr_7309)
         {
            for each(var _loc2_ in _SafeStr_7309)
            {
               if(_loc2_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get spriteData() : Vector.<ISpriteDataContainer>
      {
         return _SafeStr_9379;
      }
      
      public function get avatarData() : AvatarDataContainer
      {
         return _SafeStr_9340;
      }
      
      public function get directionData() : DirectionDataContainer
      {
         return _SafeStr_9138;
      }
      
      public function get removeData() : Array
      {
         return _SafeStr_8812 ? _SafeStr_8812 : _SafeStr_9231;
      }
      
      public function get addData() : Array
      {
         return _SafeStr_7309 ? _SafeStr_7309 : _SafeStr_9231;
      }
      
      public function toString() : String
      {
         return _SafeStr_2525;
      }
      
      public function get resetOnToggle() : Boolean
      {
         return _SafeStr_8718;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6183 = "_-X"
 * @identifier _SafeCls_6207 = "_-8M"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2525 = "_-61b"
 * @identifier _SafeStr_6788 = "_-V1k"
 * @identifier _SafeStr_7309 = "_-g1T"
 * @identifier _SafeStr_8718 = "_-5Y"
 * @identifier _SafeStr_8812 = "_-wg"
 * @identifier _SafeStr_9138 = "_-g1L"
 * @identifier _SafeStr_9231 = "_-71K"
 * @identifier _SafeStr_9340 = "_-Z10"
 * @identifier _SafeStr_9379 = "_-01Q"
 * @identifier _SafeStr_10411 = "override"
 */
