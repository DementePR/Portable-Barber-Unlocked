--!strict
-- demente_peinados.luau
-- Portable Barber Unlocked v2.1 for GTA VI 1.0.2.1 + VISE 1.2.2 or newer
-- By DementePR. Made with AI assistance. Free, single-player only.
--
-- Hairstyle and NPC names and codes: VISE and Kerosene catalogues (MIT License,
-- (c) 2026 letilav0 / ACDevkit and contributors). See CREDITS.txt.
--
--   * Any NPC's hairstyle, picked by name (lib/demente_npcs.luau), plus barber
--     hairstyles, colours and beards.
--   * Live preview: move to a name to see it on. Enter keeps it, Back undoes it.
--   * What you keep is saved and put back on when the game starts.
--   * Does not change any VISE file, or any file of another mod.
--
-- Open: F11, RB + D-pad left (R1 on PlayStation), or the VISE menu:
-- Insert -> Extensions & Custom Menus -> Portable Barber Unlocked.
-- Language: English or Spanish, in the menu (Language / Idioma).

local MenuBridge = require("menu_bridge")
local UI = require("ui_kit")
local okn, NPCS = pcall(require, "demente_npcs")

-- ---------------------------------------------------------------------------
-- Language: the texts below are written in Spanish and shown in English unless
-- the player picks Spanish.
-- ---------------------------------------------------------------------------

local EN: { [string]: string } = {
    ["Estilo Raul (largo, castano, barba)"] = "Raul style (long, brown, beard)",
    ["El Don (hacia atras, negro, barba)"] = "El Don (slicked back, black, beard)",
    ["Ondas caramelo con flequillo"] = "Caramel waves with bangs",
    ["Melena negra con flequillo"] = "Black lob with bangs",
    ["Raul (su pelo y su barba)"] = "Raul (his hair and beard)",
    ["Peinados"] = "Hairstyles",
    ["todavía no has cambiado el peinado original."] = "you have not changed the original hair yet.",
    ["Peinado original"] = "Original hair",
    ["No se pudo aplicar (tiempo agotado)"] = "Could not apply (timed out)",
    ["Este personaje no aceptó"] = "This character did not accept",
    ["Aplicado"] = "Applied",
    ["Peinado puesto, pero no se aplicó"] = "Hair is on, but this was not applied",
    ["El juego u otro mod volvió a poner el peinado anterior."] = "The game or another mod put the previous hair back.",
    ["El peinado anterior volvió a ponerse."] = "The previous hair came back.",
    ["no se pudo leer tu posicion"] = "could not read your position",
    ["el juego no lo pudo cargar"] = "the game could not load it",
    ["es mujer, va en la lista de Lucia"] = "this is a woman, she belongs in Lucia's list",
    ["es hombre, va en la lista de Jason"] = "this is a man, he belongs in Jason's list",
    ["no lleva peinado: lo quito de la lista"] = "no hair to copy, removed from the list",
    ["no se pudo leer"] = "could not be read",
    ["este peinado no le sirve a tu personaje"] = "this hair does not fit your character",
    ["tardo demasiado"] = "took too long",
    ["Cara"] = "Face",
    ["Lado"] = "Side",
    ["Espalda"] = "Back",
    ["Otro lado"] = "Other side",
    ["Normal del juego"] = "Game camera",
    ["El peinado esta puesto, pero no se pudo guardar."] = "The hair is on, but it could not be saved.",
    ["Puesto y guardado"] = "Saved",
    ["Puesto"] = "Now wearing",
    ["No se pudo leer tu posición."] = "Could not read your position.",
    ["Acércate más a un NPC (menos de 12 m) e inténtalo de nuevo."] = "Get closer to an NPC (under 12 m) and try again.",
    ["La persona mas cercana es mujer: ese peinado es para Lucia."] = "The nearest person is a woman: that hair is for Lucia.",
    ["La persona mas cercana es hombre: ese peinado es para Jason."] = "The nearest person is a man: that hair is for Jason.",
    ["Ese NPC no expone piezas de peinado."] = "That NPC's hair cannot be read.",
    ["A ese NPC no se le puede copiar el peinado (puede ir calvo o con gorra)."] = "That NPC's hair cannot be copied (bald or wearing a hat).",
    ["Girar"] = "Turn",
    ["Eliminar"] = "Remove",
    ["Eliminado de la lista"] = "Removed from the list",
    ["+ Guardar último peinado aplicado"] = "+ Save the last hair you put on",
    ["Primero aplica un peinado para guardarlo."] = "Put a hairstyle on first to save it.",
    ["Ya está en Favoritos"] = "Already in Favourites",
    ["Guardado en Favoritos"] = "Saved to Favourites",
    ["Todavía no hay favoritos"] = "No favourites yet",
    ["Quitado de Favoritos"] = "Removed from Favourites",
    ["Devolver los eliminados"] = "Bring back removed hairstyles",
    ["Peinados devueltos a las listas"] = "Hairstyles back in the lists",
    ["Peinados de Lucia"] = "Lucia's hairstyles",
    ["Peinados de Jason"] = "Jason's hairstyles",
    ["Copiar peinado del NPC cercano"] = "Copy the nearest NPC's hair",
    ["Personajes de la historia"] = "Story characters",
    ["Otros personajes"] = "Other characters",
    ["Calle"] = "Street",
    ["Trabajadores"] = "Workers",
    ["Policia"] = "Police",
    ["Pandillas"] = "Gangs",
    ["Misiones"] = "Missions",
    ["Copiar tambien la barba"] = "Copy the beard too",
    ["Mujeres NPC"] = "Female NPCs",
    ["Hombres NPC"] = "Male NPCs",
    ["Peinados de mujeres NPC"] = "Female NPC hairstyles",
    ["Peinados de hombres NPC"] = "Male NPC hairstyles",
    ["Colores de Pelo"] = "Hair colours",
    ["Sin Barba (Afeitado)"] = "No beard (shaved)",
    ["Barbas / Vello Facial"] = "Beards",
    ["Favoritos"] = "Favourites",
    ["Estilos completos"] = "Full looks",
    ["Con flequillo"] = "With bangs",
    ["Largos"] = "Long hair",
    ["Mantener mi look siempre"] = "Always keep my look",
    ["Vista previa en vivo"] = "Live preview",
    ["Peinado permanente"] = "Permanent hair",
    ["El peinado se queda con cualquier accesorio y se guarda en tu partida."] = "Your hair stays with any accessory and is stored in your save.",
    ["Vuelve el pelo original a tu partida. Guarda la partida antes de quitar el mod."] = "Your save gets the original hair back. Save your game before removing the mod.",
    ["Camara"] = "Camera",
    ["Probar todos los peinados (Auto-test)"] = "Try every hairstyle (auto-test)",
    ["Auto-test cancelado."] = "Auto-test cancelled.",
    ["Arreglar cejas"] = "Fix eyebrows",
    ["Cejas y pestanas devueltas."] = "Eyebrows and eyelashes are back.",
    ["No le falta nada."] = "Nothing is missing.",
    ["Restaurar Peinado Original"] = "Restore original hair",
    ["Cerrar"] = "Close",
    ["Cambia peinados (Jason, Lucia, NPCs), color de pelo y barba sin lag."] = "Hairstyles (barber and NPC), hair colour and beards for Lucia and Jason.",
    ["Abrir Menú de Peinados (F11)"] = "Open the hair menu (F11)",
    ["Abre la lista interactiva de peinados"] = "Opens the list of hairstyles",
    ["Copiar Peinado de NPC Cercano"] = "Copy nearest NPC's hair",
    ["Copia el peinado del NPC más cercano"] = "Copies the hair of the closest NPC",
    ["Vuelve al peinado original del personaje"] = "Puts the character's original hair back",
    ["Personaje"] = "Character",
}

local lang: string = vise.storage.get("lang")
if lang ~= "en" and lang ~= "es" then
    -- a look saved before the menu had languages: it was in Spanish
    if vise.storage.get("looks") ~= nil then
        lang = "es"
    else
        -- first start: the language of VISE (1.2.5 or newer), otherwise English
        local okl, code = pcall(function(): any
            return (vise :: any).language()
        end)
        lang = if okl and type(code) == "string" and string.sub(string.lower(code), 1, 2) == "es" then "es" else "en"
    end
end

local function T(text: string): string
    if lang == "es" then
        return text
    end
    local t = EN[text]
    if t ~= nil then
        return t
    end
    -- a count at the end: "Calle  181", "Favoritos (3)"
    local head, tail = string.match(text, "^(.-)(%s+%(?%d+%)?)$")
    if head ~= nil and EN[head] ~= nil then
        return EN[head] .. tail
    end
    -- "Aplicado: Boxed Beard"
    local left, right = string.match(text, "^(.-): (.+)$")
    if left ~= nil then
        return T(left) .. ": " .. T(right)
    end
    text = string.gsub(text, "^Lucia Peinado #", "Lucia Hairstyle #")
    text = string.gsub(text, "^Barba #", "Beard #")
    text = string.gsub(text, "^barba de ", "beard from ")
    text = string.gsub(text, "^NPC cercano", "Nearby NPC")
    text = string.gsub(text, "^No le sirve a ", "Does not fit ")
    text = string.gsub(text, "^No compatible con ", "Not compatible with ")
    text = string.gsub(text, "^Probando (%d+) peinados de ", "Trying %1 hairstyles on ")
    text = string.gsub(text, "(%d+) bloqueados, (%d+) no compatibles", "%1 blocked, %2 not compatible")
    return text
end

-- The menu kit's rows, with their texts in the chosen language.
local W = {}
function W.action(label: string, fn: any, opts: any?): any
    return UI.action(T(label), fn, opts)
end
function W.submenu(label: string, menu: any): any
    return UI.submenu(T(label), menu)
end
function W.toggle(label: string, value: boolean, fn: any): any
    return UI.toggle(T(label), value, fn)
end
function W.info(label: string): any
    return UI.info(T(label))
end
function W.choice(label: string, options: { string }, index: number, fn: any): any
    local shown_options: { string } = {}
    for _, o in options do
        table.insert(shown_options, T(o))
    end
    return UI.choice(T(label), shown_options, index, fn)
end

local LOG_PREFIX = "[demente_peinados] "
local OPEN_KEY = "F11"
local OPEN_PAD_HOLD = "RB"
local OPEN_PAD_PRESS = "DPAD_LEFT"
local GIVE_UP_SECONDS = 8.0
local VERIFY_WAIT_SECONDS = 0.65
local NONE16 = string.rep("\0", 16)
local NO_ITEM = "0x0000000000000000"

type Entry = {
    name: string,
    item: string,
    variant: string,
    model: string?,
    kit: number?,
    also: { string }?, -- mas piezas que van con el peinado
    real: { string }?, -- lo de barberia es un paquete: las piezas que el juego pone de verdad
}

type SavedFav = {
    name: string,
    slot: string, -- "hair" | "color" | "beard"
    item: string,
    variant: string,
    model: string?,
    kit: number?,
    also: { string }?,
    real: { string }?,
}

type Job = {
    slot: string, -- "hair" | "color" | "beard" | "restore"
    entry: Entry?,
    extras: { { slot: string, entry: Entry } }?,
    restore_pieces: { string }?,
    step: string, -- "request" | "streaming" | "build" | "loading" | "verify"
    request: string?,
    coll: number?,
    look: string?,
    waited: number,
    label: string,
    silent: boolean,
    mate: string?, -- el otro protagonista, cuando es a el a quien se viste
    preview: boolean?,
    from_base: boolean?, -- parte del personaje completo de antes de la vista previa
    full: { string }?, -- todas las piezas, tal cual
    given: { [string]: boolean }?, -- lo que se le dio al juego
    taken: { [string]: boolean }?, -- lo que se le quito
    shave: boolean?, -- va afeitado: la barba de fabrica tampoco entra
    on_done: ((status: string, detail: string?) -> ())?,
}

type SelfTest = {
    list: { Entry },
    slot: string,
    index: number,
    ok_count: number,
    modmee_count: number,
    fail_count: number,
    wait_next: number,
}

-- ---------------------------------------------------------------------------
-- Catálogos verificados de GTA VI 1.0.2.1
-- ---------------------------------------------------------------------------

local JASON_HAIRS: { Entry } = {
    { name = "Wavy Center Part", item = "4FDCECF8", variant = "44E21C90" },
    { name = "Caesar Cut", item = "6324C736", variant = "44E21C90" },
    { name = "Zigzag Cornrows", item = "FF092F84", variant = "44E21C90" },
    { name = "Long Slick Back", item = "C81A2FCB", variant = "44E21C90" },
    { name = "Long High-Volume Center Part", item = "C803C0B1", variant = "44E21C90" },
    { name = "Long Braided Cornrows", item = "C0C178E0", variant = "44E21C90" },
    { name = "Long Curly Ponytail", item = "B85B7B98", variant = "44E21C90" },
    { name = "Long Bangs Pixie Cut", item = "655EF880", variant = "44E21C90" },
    { name = "Lilac-Brown 90s Beachy Waves", item = "CDB118A2", variant = "44E21C90" },
    { name = "Light Blonde Wavy Spikes", item = "8B49EECC", variant = "44E21C90" },
    { name = "Skin Fade Buzz Cut", item = "A0FB660A", variant = "44E21C90" },
    { name = "Spiky Fringe Flick", item = "C3B55DBD", variant = "44E21C90" },
    { name = "Tousled Caesar Cut", item = "8F309024", variant = "44E21C90" },
    { name = "Textured Bed Head", item = "D86ED7CB", variant = "44E21C90" },
    { name = "Mid Length Wavy Ear Tuck", item = "D6B0B4D1", variant = "44E21C90" },
    { name = "Braided Cornrows Top Knot", item = "B5C4CB2A", variant = "44E21C90" },
    { name = "Braided Cornrows", item = "6D1EE72F", variant = "44E21C90" },
    { name = "NPC Copsc (M)", item = "D126E5EE", variant = "44E21C90", model = "0x083AAEAD01243A3C", kit = 0x8622990A },
}

local LUCIA_HAIRS: { Entry } = {
    { name = "Lucia Peinado #01 (64FE)", item = "64FE8159", variant = "44E21C90" },
    { name = "Shoulder Length Textured Bob", item = "FC0BF729", variant = "44E21C90" },
    { name = "NPC Hip Hop Casual (F)", item = "800F961C", variant = "44E21C90", model = "0xF019A3A9EAB9C7A6", kit = 0x0CFED7DF },
    { name = "Lucia Peinado #06 (C370)", item = "C3705DC9", variant = "44E21C90" },
    { name = "Lucia Peinado #07 (FFCB)", item = "FFCBD49F", variant = "44E21C90" },
    { name = "Lucia Peinado #09 (FEE3)", item = "FEE37915", variant = "44E21C90" },
    { name = "Lucia Peinado #10 (FE28)", item = "FE284059", variant = "44E21C90" },
    { name = "Lucia Peinado #11 (FD80)", item = "FD805CF8", variant = "44E21C90" },
    { name = "Lucia Peinado #12 (FCDB)", item = "FCDB8372", variant = "44E21C90" },
    { name = "Lucia Peinado #13 (FBF9)", item = "FBF9C71C", variant = "44E21C90" },
    { name = "Lucia Peinado #15 (FB1E)", item = "FB1E44ED", variant = "44E21C90" },
    { name = "Lucia Peinado #16 (FB04)", item = "FB04AEBB", variant = "44E21C90" },
    { name = "Lucia Peinado #17 (FA8E)", item = "FA8E0D33", variant = "44E21C90" },
    { name = "Lucia Peinado #18 (F9DF)", item = "F9DF48D3", variant = "44E21C90" },
    { name = "Lucia Peinado #19 (F9B3)", item = "F9B3548C", variant = "44E21C90" },
    { name = "Lucia Peinado #20 (F8A0)", item = "F8A00219", variant = "44E21C90" },
    { name = "Lucia Peinado #21 (F85F)", item = "F85F4B22", variant = "44E21C90" },
    { name = "Lucia Peinado #22 (F7DB)", item = "F7DB2AF5", variant = "44E21C90" },
    { name = "NPC Bikini Car Wash (F)", item = "F7D5F3DE", variant = "44E21C90", model = "0x08B0754C4C4B1345", kit = 0x3F4D392B },
    { name = "Lucia Peinado #24 (F7A4)", item = "F7A4620E", variant = "44E21C90" },
    { name = "Lucia Peinado #25 (F6E4)", item = "F6E45EAE", variant = "44E21C90" },
    { name = "Lucia Peinado #26 (F63B)", item = "F63BBC7F", variant = "44E21C90" },
    { name = "Lucia Peinado #27 (F63B)", item = "F63B3EF6", variant = "44E21C90" },
    { name = "NPC Driver Bus (F)", item = "F62DC22D", variant = "44E21C90", model = "0xE9F3537086D0599A", kit = 0xCE8DD7BA },
    { name = "Lucia Peinado #29 (F62A)", item = "F62A9C93", variant = "44E21C90" },
    { name = "Lucia Peinado #30 (F568)", item = "F5686632", variant = "44E21C90" },
    { name = "Lucia Peinado #31 (F4E7)", item = "F4E7C8B7", variant = "44E21C90" },
    { name = "Lucia Peinado #32 (F4E4)", item = "F4E4FB29", variant = "44E21C90" },
    { name = "Lucia Peinado #33 (F4DE)", item = "F4DE2DC9", variant = "44E21C90" },
    { name = "Lucia Peinado #34 (F48F)", item = "F48F8DAA", variant = "44E21C90" },
    { name = "Lucia Peinado #35 (F40C)", item = "F40C715F", variant = "44E21C90" },
    { name = "Lucia Peinado #36 (F34F)", item = "F34FDA59", variant = "44E21C90" },
    { name = "Lucia Peinado #37 (F2F7)", item = "F2F73AC4", variant = "44E21C90" },
    { name = "Lucia Peinado #38 (F2D7)", item = "F2D75698", variant = "44E21C90" },
    { name = "Lucia Peinado #39 (F2A3)", item = "F2A3C085", variant = "44E21C90" },
    { name = "Lucia Peinado #40 (F280)", item = "F280EEBD", variant = "44E21C90" },
    { name = "Lucia Peinado #41 (F197)", item = "F197AC78", variant = "44E21C90" },
    { name = "Lucia Peinado #42 (F116)", item = "F116B600", variant = "44E21C90" },
    { name = "Lucia Peinado #43 (F0CB)", item = "F0CB831E", variant = "44E21C90" },
    { name = "Lucia Peinado #44 (F0AD)", item = "F0AD9952", variant = "44E21C90" },
    { name = "Lucia Peinado #45 (F041)", item = "F04170AD", variant = "44E21C90" },
    { name = "Lucia Peinado #46 (EFEE)", item = "EFEE5A3D", variant = "44E21C90" },
    { name = "Lucia Peinado #47 (EFC0)", item = "EFC00420", variant = "44E21C90" },
    { name = "Lucia Peinado #48 (EFB8)", item = "EFB8EB37", variant = "44E21C90" },
    { name = "Lucia Peinado #49 (EFA5)", item = "EFA5AB86", variant = "44E21C90" },
    { name = "Lucia Peinado #50 (EF89)", item = "EF8985DE", variant = "44E21C90" },
    { name = "Lucia Peinado #51 (EF19)", item = "EF1908D4", variant = "44E21C90" },
    { name = "Lucia Peinado #52 (EE6F)", item = "EE6F675B", variant = "44E21C90" },
    { name = "Lucia Peinado #53 (EE6C)", item = "EE6C712E", variant = "44E21C90" },
    { name = "Lucia Peinado #54 (EE25)", item = "EE257325", variant = "44E21C90" },
    { name = "Lucia Peinado #55 (EE1D)", item = "EE1DDF10", variant = "44E21C90" },
    { name = "Lucia Peinado #56 (EDAB)", item = "EDABB147", variant = "44E21C90" },
    { name = "Lucia Peinado #57 (ED2B)", item = "ED2B8C31", variant = "44E21C90" },
    { name = "Lucia Peinado #58 (ECA1)", item = "ECA10CB6", variant = "44E21C90" },
    { name = "Lucia Peinado #59 (EBE8)", item = "EBE8BE56", variant = "44E21C90" },
    { name = "Lucia Peinado #60 (EB6B)", item = "EB6B68EC", variant = "44E21C90" },
    { name = "Lucia Peinado #61 (EB55)", item = "EB555AB0", variant = "44E21C90" },
    { name = "Lucia Peinado #62 (EB4C)", item = "EB4C82FD", variant = "44E21C90" },
    { name = "NPC Concession Staff (F)", item = "EB38D4ED", variant = "44E21C90", model = "0xF09EB89E2DC62AAC", kit = 0x13B56228 },
    { name = "Lucia Peinado #64 (EB01)", item = "EB01FEE2", variant = "44E21C90" },
    { name = "Lucia Peinado #65 (EAEE)", item = "EAEEDE43", variant = "44E21C90" },
    { name = "Lucia Peinado #66 (EAD5)", item = "EAD5CB18", variant = "44E21C90" },
    { name = "Lucia Peinado #67 (EAB1)", item = "EAB151C1", variant = "44E21C90" },
    { name = "Lucia Peinado #68 (EAA1)", item = "EAA15C9D", variant = "44E21C90" },
    { name = "Lucia Peinado #69 (EA65)", item = "EA65FC96", variant = "44E21C90" },
    { name = "Lucia Peinado #70 (E998)", item = "E9981963", variant = "44E21C90" },
    { name = "Lucia Peinado #71 (E8F3)", item = "E8F38CF1", variant = "44E21C90" },
    { name = "Lucia Peinado #72 (E8C2)", item = "E8C2F32A", variant = "44E21C90" },
    { name = "Lucia Peinado #73 (E7F7)", item = "E7F752CB", variant = "44E21C90" },
    { name = "Lucia Peinado #74 (E7C0)", item = "E7C0529C", variant = "44E21C90" },
    { name = "Lucia Peinado #75 (E746)", item = "E746BFF9", variant = "44E21C90" },
    { name = "Lucia Peinado #76 (E72B)", item = "E72BDAAF", variant = "44E21C90" },
    { name = "Lucia Peinado #77 (E6CD)", item = "E6CD55E2", variant = "44E21C90" },
    { name = "Lucia Peinado #78 (E534)", item = "E5349F01", variant = "44E21C90" },
    { name = "Lucia Peinado #79 (E51F)", item = "E51F14B8", variant = "44E21C90" },
    { name = "Lucia Peinado #80 (E4F1)", item = "E4F1B6A2", variant = "44E21C90" },
    { name = "NPC Kurts Barber (F)", item = "E3CD831E", variant = "44E21C90", model = "0x0F635103CE08A16E", kit = 0x3F4D392B },
    { name = "Lucia Peinado #82 (E2DB)", item = "E2DB323D", variant = "44E21C90" },
    { name = "Lucia Peinado #83 (E26F)", item = "E26F6993", variant = "44E21C90" },
    { name = "NPC Corporate Formal (F)", item = "E1458453", variant = "44E21C90", model = "0x05FE32FB3876D61D", kit = 0xBB5D2525 },
    { name = "Lucia Peinado #86 (E13B)", item = "E13BA9DA", variant = "44E21C90" },
    { name = "Lucia Peinado #87 (E0EB)", item = "E0EBF4D1", variant = "44E21C90" },
    { name = "Lucia Peinado #88 (E0E9)", item = "E0E9D730", variant = "44E21C90" },
    { name = "Lucia Peinado #89 (E094)", item = "E0946339", variant = "44E21C90" },
    { name = "Lucia Peinado #90 (DF84)", item = "DF84DD98", variant = "44E21C90" },
    { name = "Lucia Peinado #91 (DF80)", item = "DF8014A3", variant = "44E21C90" },
    { name = "Lucia Peinado #92 (DE76)", item = "DE768796", variant = "44E21C90" },
    { name = "Lucia Peinado #93 (DE2E)", item = "DE2ED81E", variant = "44E21C90" },
    { name = "Lucia Peinado #94 (DB3F)", item = "DB3F82BA", variant = "44E21C90" },
    { name = "Lucia Peinado #95 (DB34)", item = "DB348EE4", variant = "44E21C90" },
    { name = "Lucia Peinado #96 (DA5B)", item = "DA5B2203", variant = "44E21C90" },
    { name = "Lucia Peinado #97 (DA1C)", item = "DA1C2445", variant = "44E21C90" },
    { name = "Lucia Peinado #98 (D7BE)", item = "D7BEDD6B", variant = "44E21C90" },
    { name = "Lucia Peinado #99 (D75A)", item = "D75A2A4D", variant = "44E21C90" },
    { name = "Lucia Peinado #100 (D703)", item = "D703F567", variant = "44E21C90" },
    { name = "Lucia Peinado #101 (D6EB)", item = "D6EB009D", variant = "44E21C90" },
    { name = "Lucia Peinado #102 (D63F)", item = "D63F8EB4", variant = "44E21C90" },
    { name = "Lucia Peinado #103 (D62F)", item = "D62FE3BA", variant = "44E21C90" },
    { name = "Lucia Peinado #104 (D571)", item = "D57106FD", variant = "44E21C90" },
    { name = "Lucia Peinado #105 (D530)", item = "D530B2C7", variant = "44E21C90" },
    { name = "Lucia Peinado #106 (D50F)", item = "D50F8528", variant = "44E21C90" },
    { name = "Lucia Peinado #107 (D4AC)", item = "D4ACF877", variant = "44E21C90" },
    { name = "Lucia Peinado #108 (D4AC)", item = "D4ACD6DB", variant = "44E21C90" },
    { name = "Lucia Peinado #109 (D45D)", item = "D45DE3FB", variant = "44E21C90" },
    { name = "Lucia Peinado #110 (D436)", item = "D436F9C3", variant = "44E21C90" },
    { name = "Lucia Peinado #111 (D3F8)", item = "D3F83BE7", variant = "44E21C90" },
    { name = "Lucia Peinado #112 (D3C5)", item = "D3C5BC78", variant = "44E21C90" },
    { name = "Lucia Peinado #113 (D2EC)", item = "D2ECD9F0", variant = "44E21C90" },
    { name = "Lucia Peinado #114 (D2E3)", item = "D2E32648", variant = "44E21C90" },
    { name = "Lucia Peinado #115 (D2C2)", item = "D2C21243", variant = "44E21C90" },
    { name = "Lucia Peinado #116 (D2AD)", item = "D2AD2767", variant = "44E21C90" },
    { name = "NPC Copsc (M)", item = "D126E5EE", variant = "44E21C90", model = "0x083AAEAD01243A3C", kit = 0x8622990A },
    { name = "Lucia Peinado #118 (D125)", item = "D1254132", variant = "44E21C90" },
    { name = "Lucia Peinado #119 (D0CA)", item = "D0CA3DF5", variant = "44E21C90" },
    { name = "Lucia Peinado #120 (D03F)", item = "D03F4354", variant = "44E21C90" },
    { name = "Lucia Peinado #121 (CFAB)", item = "CFABCDA4", variant = "44E21C90" },
    { name = "Messy Ponytail & Bangs", item = "F2DD4D8D", variant = "44E21C90" },
}

local NPC_HAIRS_M: { Entry } = {
    { name = "NPC Copsc (M)", item = "D126E5EE", variant = "44E21C90", model = "0x083AAEAD01243A3C", kit = 0x8622990A },
}

local NPC_HAIRS_F: { Entry } = {
    { name = "NPC Corporate Formal (F)", item = "E1458453", variant = "44E21C90", model = "0x05FE32FB3876D61D", kit = 0xBB5D2525 },
    { name = "NPC Bikini Car Wash (F)", item = "F7D5F3DE", variant = "44E21C90", model = "0x08B0754C4C4B1345", kit = 0x3F4D392B },
    { name = "NPC Kurts Barber (F)", item = "E3CD831E", variant = "44E21C90", model = "0x0F635103CE08A16E", kit = 0x3F4D392B },
    { name = "NPC Driver Bus (F)", item = "F62DC22D", variant = "44E21C90", model = "0xE9F3537086D0599A", kit = 0xCE8DD7BA },
    { name = "NPC Hip Hop Casual (F)", item = "800F961C", variant = "44E21C90", model = "0xF019A3A9EAB9C7A6", kit = 0x0CFED7DF },
    { name = "NPC Concession Staff (F)", item = "EB38D4ED", variant = "44E21C90", model = "0xF09EB89E2DC62AAC", kit = 0x13B56228 },
}

local HAIR_COLORS: { Entry } = {
    { name = "Intense Dark Brown", item = "AFA8B4C2", variant = "44E21C90" },
    { name = "Color #02 (B969)", item = "B9691420", variant = "44E21C90" },
    { name = "Warm Dark Blonde", item = "B8E9C6D3", variant = "44E21C90" },
    { name = "Magenta & Black", item = "5A9576B6", variant = "44E21C90" },
    { name = "Pale Brown", item = "F1739E53", variant = "44E21C90" },
    { name = "Copper Brown Highlights", item = "9CEEFE09", variant = "44E21C90" },
    { name = "Bleach Blonde Balayage", item = "DE67B66D", variant = "44E21C90" },
    { name = "Muted Platinum Rose", item = "00186F21", variant = "44E21C90" },
    { name = "Faint Platinum Rose", item = "800AEF08", variant = "44E21C90" },
    { name = "Lilac Blue", item = "5E3FE0CE", variant = "44E21C90" },
    { name = "Bleach Blonde Highlights", item = "41DBFD38", variant = "44E21C90" },
    { name = "Brown Ash", item = "1184D696", variant = "44E21C90" },
    { name = "Golden Bleach Blonde", item = "CBB610EE", variant = "44E21C90" },
    { name = "Brown-Blonde Ombre", item = "4DF17C18", variant = "44E21C90" },
    { name = "Green", item = "CAB3FBD3", variant = "44E21C90" },
    { name = "Dark Brown", item = "CA00E972", variant = "44E21C90" },
    { name = "Denim Blue", item = "338D8B6A", variant = "44E21C90" },
    { name = "Pastel Lilac", item = "FC93C855", variant = "44E21C90" },
    { name = "Light Blonde", item = "18661102", variant = "44E21C90" },
    { name = "Off Black", item = "474B29D9", variant = "44E21C90" },
    { name = "Light Brown Highlights", item = "6EB6A199", variant = "44E21C90" },
    { name = "Copper Brown", item = "02851771", variant = "44E21C90" },
    { name = "Jet Black", item = "09002D44", variant = "44E21C90" },
    { name = "Brown Balayage", item = "480737A0", variant = "44E21C90" },
}

local BEARDS: { Entry } = {
    { name = "Chevron Mustache", item = "673142A6", variant = "44E21C90" },
    { name = "Barba #02 (8580)", item = "8580B9D6", variant = "44E21C90" },
    { name = "Barba #03 (1F9F)", item = "1F9F4954", variant = "44E21C90" },
    { name = "Barba #04 (CA49)", item = "CA49803A", variant = "44E21C90" },
    { name = "Barba #05 (5BB6)", item = "5BB615AC", variant = "44E21C90" },
    { name = "Barba #06 (7BF3)", item = "7BF39BA2", variant = "44E21C90" },
    { name = "Barba #07 (D4D4)", item = "D4D4A60C", variant = "44E21C90" },
    { name = "Barba #08 (B41B)", item = "B41B2C39", variant = "44E21C90" },
    { name = "Barba #09 (24AD)", item = "24ADB8C0", variant = "44E21C90" },
    { name = "Barba #10 (DEAC)", item = "DEAC2EB8", variant = "44E21C90" },
    { name = "Barba #11 (C845)", item = "C845A4DF", variant = "44E21C90" },
    { name = "Barba #12 (2BAE)", item = "2BAEF245", variant = "44E21C90" },
}

-- Peinados del juego con flequillo (Lucia) y largos (Jason), con su nombre oficial
local LUCIA_BANGS: { Entry } = {
    { name = "Clasped Bun & Wavy Bangs", item = "4C3B26B0", variant = "44E21C90" },
    { name = "Long Wavy & Choppy Bangs", item = "D037834B", variant = "44E21C90" },
    { name = "Tousled Lob & Bangs", item = "EAC54D48", variant = "44E21C90" },
    { name = "High Top Knot & Bangs", item = "E2FDC745", variant = "44E21C90" },
    { name = "Messy Ponytail & Bangs", item = "F2DD4D8D", variant = "44E21C90" },
    { name = "Short Ponytail & Bangs", item = "32E4D122", variant = "44E21C90" },
    { name = "Long Bangs Pixie Cut", item = "655EF880", variant = "44E21C90" },
}

local JASON_LONG: { Entry } = {
    { name = "Long Straight Ear Tuck", item = "645AA814", variant = "44E21C90" },
    { name = "Long Slick Back", item = "C81A2FCB", variant = "44E21C90" },
    { name = "Long Wavy Ear Tuck", item = "C3AEC1FA", variant = "44E21C90" },
    { name = "Long High-Volume Center Part", item = "C803C0B1", variant = "44E21C90" },
    { name = "Shoulder Length Swept Back", item = "F627EE5C", variant = "44E21C90" },
    { name = "Mid Length Slick Back", item = "63B962EE", variant = "44E21C90" },
    { name = "Mid Length Wavy Ear Tuck", item = "D6B0B4D1", variant = "44E21C90" },
    { name = "Slick Back Ear Tuck", item = "A21A9B35", variant = "44E21C90" },
    { name = "Shaggy Ear Tuck", item = "E177AC06", variant = "44E21C90" },
    { name = "Shaggy Rock Star", item = "99F3DAD5", variant = "44E21C90" },
    { name = "Wavy Slick Back", item = "1A89F2EA", variant = "44E21C90" },
}

-- Barbas de barbería con su nombre oficial
local SHOP_BEARDS: { Entry } = {
    { name = "5 O'Clock Shadow", item = "8806044F", variant = "44E21C90" },
    { name = "Boxed Beard", item = "24CDC4D4", variant = "44E21C90" },
    { name = "Chevron Beardstache", item = "52459A07", variant = "44E21C90" },
    { name = "Chevron Woodsprite", item = "11399DAC", variant = "44E21C90" },
    { name = "Circle Beard & Goatee", item = "04BCFEF3", variant = "44E21C90" },
    { name = "Circle Beard & Growth", item = "E219B9AD", variant = "44E21C90" },
    { name = "Designer Stubble", item = "B0AF6339", variant = "44E21C90" },
    { name = "Door Knocker", item = "BA1E795F", variant = "44E21C90" },
    { name = "Friendly Mutton Chops", item = "8C5B9DDA", variant = "44E21C90" },
    { name = "Full Beard & Chin Puff", item = "0CB68EE6", variant = "44E21C90" },
    { name = "Garibaldi", item = "6F655A02", variant = "44E21C90" },
    { name = "Half Horseshoe & Chin Patch", item = "96CA28CB", variant = "44E21C90" },
    { name = "Half Horseshoe Mustache", item = "078C943A", variant = "44E21C90" },
    { name = "Heavy Growth", item = "195A26F5", variant = "44E21C90" },
    { name = "Heavy Stubble", item = "43987B75", variant = "44E21C90" },
    { name = "Hipster Mustache", item = "8BF319BD", variant = "44E21C90" },
    { name = "Horseshoe & Growth", item = "D34B1C10", variant = "44E21C90" },
    { name = "Horseshoe Woodsprite", item = "55B83094", variant = "44E21C90" },
    { name = "Light Growth", item = "D1259691", variant = "44E21C90" },
    { name = "Lumberjack", item = "699AD875", variant = "44E21C90" },
    { name = "Medium Growth", item = "DF1C327E", variant = "44E21C90" },
    { name = "Mutton Chops", item = "4F7220BC", variant = "44E21C90" },
    { name = "Patchy Chevron & Goatee", item = "B5A160BD", variant = "44E21C90" },
    { name = "Patchy Horseshoe & Goatee", item = "EFFAD56F", variant = "44E21C90" },
    { name = "Pencil Mustache", item = "013D77F8", variant = "44E21C90" },
    { name = "Pencil Mustache & Chin Apron", item = "D09F1C74", variant = "44E21C90" },
    { name = "Royale", item = "33F2E31E", variant = "44E21C90" },
    { name = "Shaped Full Beard", item = "52782A30", variant = "44E21C90" },
    { name = "Shaped Stubble", item = "AA57D686", variant = "44E21C90" },
    { name = "Short Stubble", item = "35C8DFD6", variant = "44E21C90" },
    { name = "Smart Stubble", item = "96D6A1F0", variant = "44E21C90" },
    { name = "Square Goatee", item = "7DA27D1C", variant = "44E21C90" },
    { name = "Tapered Beard", item = "6EE5E30B", variant = "44E21C90" },
    { name = "Unkempt Circle Beard", item = "413607AC", variant = "44E21C90" },
    { name = "Unkempt Full Beard", item = "34AF6B37", variant = "44E21C90" },
    { name = "Untrimmed Growth", item = "B90973E9", variant = "44E21C90" },
    { name = "Van Dyke", item = "9C1FBA16", variant = "44E21C90" },
    { name = "Wispy Horseshoe & Growth", item = "8B570C29", variant = "44E21C90" },
    { name = "Woolly Boxed Beard", item = "7B4871C8", variant = "44E21C90" },
    { name = "Woolly Full Beard", item = "E4EBC50D", variant = "44E21C90" },
    { name = "Yeard", item = "D76DAA15", variant = "44E21C90" },
}

-- Estilos completos: peinado + color (+ barba) en un solo paso
type Style = {
    name: string,
    hair: Entry,
    extras: { { slot: string, entry: Entry } },
}

local STYLES_J: { Style } = {
    {
        name = "Estilo Raul (largo, castano, barba)",
        hair = { name = "Long Straight Ear Tuck", item = "645AA814", variant = "44E21C90" },
        extras = {
            { slot = "color", entry = { name = "Dark Brown", item = "CA00E972", variant = "44E21C90" } },
            { slot = "beard", entry = { name = "Boxed Beard", item = "24CDC4D4", variant = "44E21C90" } },
        },
    },
    {
        name = "El Don (hacia atras, negro, barba)",
        hair = { name = "Long Slick Back", item = "C81A2FCB", variant = "44E21C90" },
        extras = {
            { slot = "color", entry = { name = "Jet Black", item = "09002D44", variant = "44E21C90" } },
            { slot = "beard", entry = { name = "Boxed Beard", item = "24CDC4D4", variant = "44E21C90" } },
        },
    },
}

local STYLES_L: { Style } = {
    {
        name = "Ondas caramelo con flequillo",
        hair = { name = "Long Wavy & Choppy Bangs", item = "D037834B", variant = "44E21C90" },
        extras = { { slot = "color", entry = { name = "Brown Balayage", item = "480737A0", variant = "44E21C90" } } },
    },
    {
        name = "Melena negra con flequillo",
        hair = { name = "Tousled Lob & Bangs", item = "EAC54D48", variant = "44E21C90" },
        extras = { { slot = "color", entry = { name = "Jet Black", item = "09002D44", variant = "44E21C90" } } },
    },
}

-- Todos los codigos oficiales de cada tipo: sirven para reconocer lo que ya
-- lleva puesto el personaje y quitarlo antes de poner lo nuevo.
local ALL_HAIR_IDS = "7605D5AE 41DD638C A67523E5 1E259C1D 96D13416 3BFACEDA CD6EA270 8513909B 947D308E 304FC071 C03607FF 866E9471 29BD2A5F FBE074E4 B54C9127 FBBF3287 0AD3D798 8EFB448A 3CF07332 935C3E48 98834A42 1037C777 69D7CBBD 9A1FF76A E6A55669 AB8F7BDD 29C6BDA7 3F0A22D4 7C47AE26 D3EC9FE9 685F13E9 597B4E72 2F59D6C2 B3D8A9A3 684BD597 C095A5D1 A4C2048E C128C443 6D1EE72F E8CB50F5 B5C4CB2A 28D014D8 07F3877B FA00B62E 1D013211 1DB87671 6324C736 AE3555CF 78A96960 5063C02A 4C3B26B0 43376406 450D4ACA 2EE74408 CC9F8AB2 9A08DDDE F95F2035 B82FE78D DB36E947 8BB23C23 877BA630 BD0EE48C EBF192E4 282B1106 7D4F9F5E C176C4E7 6DECE159 1FD12783 0A04CD26 27CB6724 963F2722 5437DE07 8BFE8FC2 A0803A27 DBF7CD16 EDF796F8 8092D98E 0666CDA6 5FF9F58B E1040419 254BC70B 755EAF1B 75E3010B DD5B5249 CC198669 96AA2F0D E2FDC745 FE4ADA00 0ED3B80B D710692A CCE8414E 448D8E9B 4D45DDC3 A5E30DC0 CF1D6034 34540D68 4C4ECAE2 8B49EECC CDB118A2 24100908 655EF880 C0C178E0 B85B7B98 C803C0B1 C81A2FCB BF9D1D54 645AA814 04978C49 4BCCDD45 D037834B 59A58B7F FDC422D2 C3AEC1FA 8F9032D6 1B4DBFC8 79C707CF AE3D0233 F002201B F2DD4D8D D4D9B2D2 63B962EE D6B0B4D1 73DC9FB7 E13B8318 3A9D2AD2 08B64701 19D15847 52AA6880 57DCA7C7 ACBF2958 8FEDD572 99B2E8FC 07AC3411 30D31103 0099FBBC E5AC8E82 25C88D91 6A8A0AAB FC9EBB2E 6291E9E3 55EA8B7B 30E2175C 317DA28B 61ADDDBE 49424D94 1DF8FC92 E177AC06 43404776 99F3DAD5 E2E1E38B E8159104 D8C4D7B9 32E4D122 AE893A57 D5CE1398 F37F3A4B 9321322F AEF8B93E F627EE5C FC0BF729 B213371A CAD7DF59 E77F53FC C973CDF1 A0FB660A 4FB4048F 3B76E107 090CCD62 BF6FF707 A21A9B35 02A9C05C 481CCFC9 8FA094EF BD5DE29F C3B55DBD 8F1EA0DA 56D3EE57 DEEA2F5C E5B081A3 4C940760 F1CC5E21 140A2F46 59A05B59 C25487C9 C8C8B6D7 89D3BD7C 1A13788B E69792B9 F83D3604 4DC45C70 D7C5362A 2049FB9C A4058799 3697B067 D86ED7CB 5042810F DB488B59 CFAEF1BA A16F66BC 88EB8E49 33C163F6 08FE0E70 36DAEACE 8F309024 EAC54D48 2800EF5A 419FFB4E 0776D216 9AB945D0 1435EDB4 78A8F1D5 5B6E6FF1 AB945CBE 990817B3 89A8D826 5B0C7950 4FDCECF8 0C517518 0532D9D4 211EC1B3 E2796878 A6BEB8F3 DF486839 D5DC5561 1A89F2EA 9121FB18 4471CC0F 16C26E5D CF536098 A5B50D5C 90C24643 FF092F84"
local ALL_COLOR_IDS = "1F0805BF 416ACA84 58AF07F4 F9EB6D74 DE67B66D 41DBFD38 30940296 088F6611 22D3D80E 88F3B695 1184D696 480737A0 C070C50C FB564B9F 4DF17C18 02F45B60 DE12559E 02851771 9CEEFE09 A215192A D456FDAD CA00E972 36B094F3 D682827D 0892669C AFC035F6 338D8B6A 6478EDA0 3CBFD9B5 800AEF08 CBB610EE 69E79DAA 6B322B61 CAB3FBD3 E6B433D3 302259C5 42A9A6B5 9EB901A1 AFA8B4C2 D085BCC8 D04280BC 0106D882 46D958D3 580EFB3E 6FCE18C7 09002D44 18661102 4EF34235 FC48B3FD 6EB6A199 EC21F1BD 5A3E1AE1 0E566BDA 5E3FE0CE 5A9576B6 E82DC9F9 DE15F555 EC17ADA7 8F2D6608 00186F21 474B29D9 F1739E53 2944B2BF FC93C855 263707E6 2E1280D4 E49D6DE7 321A31CE 6B5D21DE 6E624BB7 C8A2DC68 48A1C06F 74BFAD8B 12647B3D 1121B4AA CCF95E21 B8E9C6D3 1DACD69D 8F63638E"
local ALL_BEARD_IDS = "CA300F9A 8806044F 24CDC4D4 52459A07 673142A6 11399DAC 04BCFEF3 E219B9AD B0AF6339 BA1E795F 8C5B9DDA 0CB68EE6 6F655A02 96CA28CB 078C943A 195A26F5 43987B75 8BF319BD D34B1C10 55B83094 D1259691 699AD875 DF1C327E 4F7220BC B5A160BD EFFAD56F 013D77F8 D09F1C74 33F2E31E 52782A30 AA57D686 35C8DFD6 96D6A1F0 7DA27D1C 6EE5E30B 413607AC 34AF6B37 B90973E9 9C1FBA16 8B570C29 7B4871C8 E4EBC50D D76DAA15"

-- Conjuntos O(1) para reemplazar SOLO el slot pedido sin tocar ropa ni otros mods
local HAIR_SET: { [string]: boolean } = {}
for _, e in JASON_HAIRS do HAIR_SET[e.item] = true end
for _, e in LUCIA_HAIRS do HAIR_SET[e.item] = true end
for _, e in NPC_HAIRS_M do HAIR_SET[e.item] = true end
for _, e in NPC_HAIRS_F do HAIR_SET[e.item] = true end
for id in string.gmatch(ALL_HAIR_IDS, "%x+") do HAIR_SET[id] = true end

-- Solo los de las listas del juego: con esto se reconoce el pelo de un NPC
local KNOWN_HAIR: { [string]: boolean } = table.clone(HAIR_SET)
local SHOP_HAIR: { [string]: boolean } = {}
for id in string.gmatch(ALL_HAIR_IDS, "%x+") do SHOP_HAIR[id] = true end

local COLOR_SET: { [string]: boolean } = {}
for _, e in HAIR_COLORS do COLOR_SET[e.item] = true end
for id in string.gmatch(ALL_COLOR_IDS, "%x+") do COLOR_SET[id] = true end

local BEARD_SET: { [string]: boolean } = {}
for _, e in BEARDS do BEARD_SET[e.item] = true end
for id in string.gmatch(ALL_BEARD_IDS, "%x+") do BEARD_SET[id] = true end

-- ---------------------------------------------------------------------------
-- Helpers de nativos y estado local (cero globales)
-- ---------------------------------------------------------------------------

local function log(msg: string)
    vise.log(LOG_PREFIX .. msg)
end

local function notify(msg: string, secs: number?)
    pcall(UI.notify, T(msg), { seconds = secs or 2.8 })
end

local function call(name: string, sig: string, ...: any): any
    local ok, res = pcall(vise.native.call, name, sig, ...)
    if not ok then
        return nil
    end
    return res
end

local LUCIA_MODEL = string.upper(vise.mm3_64("player_story000_00"))
local JASON_MODEL = string.upper(vise.mm3_64("player_story000_01"))

local function current_ped(): string?
    local p = call("PLAYER::PLAYER_PED_ID", "->h")
    if type(p) == "string" and p ~= "" and p ~= NONE16 then
        return p
    end
    return nil
end

local function current_lead(ped: string): string
    local m = call("ENTITY::GET_ENTITY_MODEL", "h->u64", ped)
    if type(m) == "string" then
        local u = string.upper(m)
        if u == JASON_MODEL then
            return "J"
        elseif u == LUCIA_MODEL then
            return "L"
        end
    end
    return "U"
end

local function lead_name(lead: string): string
    if lead == "J" then return "Jason" end
    if lead == "L" then return "Lucia" end
    return "Personaje"
end

local function pieces_of(coll: number): { string }
    local out: { string } = {}
    for i = 0, 1023 do
        local piece = call("VISE::_GET_OUTFIT_COLLECTION_ITEM", "i32,i32->u64", coll, i)
        if type(piece) ~= "string" or piece == NO_ITEM then
            break
        end
        table.insert(out, string.upper(piece))
    end
    return out
end

local function read_ped_pieces(ped: string): { string }?
    local c = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
    if type(c) ~= "number" then
        return nil
    end
    local ok = call("MISC::_COPY_PED_OUTFIT_TO_COLLECTION", "h,i32->b", ped, c)
    local list = pieces_of(c)
    call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", c)
    if ok ~= true or #list == 0 then
        return nil
    end
    return list
end

local function item_hex(piece: string): string
    return string.upper(string.sub(piece, -8))
end

local function variant_hex(piece: string): string
    if #piece >= 18 then
        return string.upper(string.sub(piece, 3, 10))
    end
    return "44E21C90"
end

local function piece_str(e: Entry): string
    return "0x" .. e.variant .. e.item
end

-- Estado local del mod
local job: Job? = nil
local selftest: SelfTest? = nil
local pending_open = false
local original_hair: { [string]: { string } } = {}
local last_applied: { [string]: Entry } = {}
local favorites: { SavedFav } = {}
local warned_modmee = false

-- Cargar favoritos guardados en el almacén privado del script
do
    local saved = vise.storage.get("favorites")
    if type(saved) == "table" then
        for _, v in ipairs(saved :: { any }) do
            if type(v) == "table" and type(v.name) == "string" and type(v.item) == "string" and type(v.variant) == "string" then
                table.insert(favorites, {
                    name = v.name,
                    slot = if type(v.slot) == "string" then v.slot else "hair",
                    item = string.upper(v.item),
                    variant = string.upper(v.variant),
                    model = if type(v.model) == "string" then v.model else nil,
                    kit = if type(v.kit) == "number" then v.kit else nil,
                    also = if type(v.also) == "table" then v.also else nil,
                    real = if type(v.real) == "table" then v.real else nil,
                })
                if (v.slot == nil or v.slot == "hair") then
                    HAIR_SET[string.upper(v.item)] = true
                    if type(v.real) == "table" then
                        for _, id in v.real do
                            HAIR_SET[id] = true
                        end
                    end
                end
            end
        end
    end
end

local function save_favorites()
    vise.storage.set("favorites", favorites)
end

-- ---------------------------------------------------------------------------
-- Motor de aplicación de peinado + verificación real sobre el personaje
-- ---------------------------------------------------------------------------

local function release_job(j: Job)
    if j.coll ~= nil then
        call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", j.coll)
        j.coll = nil
    end
    if j.request ~= nil then
        call("MISC::_RELEASE_OUTFIT_REQUEST", "h->", j.request)
        j.request = nil
    end
end

-- El juego puede soltar la ropa de un NPC cuando nadie la pide: la peticion del
-- peinado puesto se conserva hasta que se pone otro.
local held_shown: string? = nil
local held_kept: string? = nil
local held_beard: string? = nil
local held_mate: { [string]: string } = {}

local function drop_request(h: string?)
    if h ~= nil then
        call("MISC::_RELEASE_OUTFIT_REQUEST", "h->", h)
    end
end

local function hold_shown(h: string?)
    if held_shown ~= nil and held_shown ~= held_kept then
        drop_request(held_shown)
    end
    held_shown = h
end

local function keep_shown()
    if held_kept ~= nil and held_kept ~= held_shown then
        drop_request(held_kept)
    end
    held_kept = held_shown
end

local function snapshot_original_if_needed(ped: string, pieces: { string })
    local lead = current_lead(ped)
    if original_hair[lead] ~= nil then
        return
    end
    local snap: { string } = {}
    for _, p in pieces do
        local it = item_hex(p)
        if HAIR_SET[it] or COLOR_SET[it] or BEARD_SET[it] then
            table.insert(snap, p)
        end
    end
    original_hair[lead] = snap
end

local function should_strip(slot: string, piece: string): boolean
    local it = item_hex(piece)
    if slot == "hair" then
        return HAIR_SET[it] == true
    elseif slot == "color" then
        return COLOR_SET[it] == true
    elseif slot == "beard" then
        return BEARD_SET[it] == true
    elseif slot == "restore" then
        return HAIR_SET[it] == true or COLOR_SET[it] == true or BEARD_SET[it] == true
    end
    return false
end

-- El personaje completo (todas sus piezas) con el look confirmado. Las vistas
-- previas se hacen siempre a partir de aqui, asi que nada se pierde por el camino.
local base: { [string]: { string } } = {}

local function build_look(j: Job, ped: string): boolean
    local pieces = if j.full ~= nil then j.full
        elseif j.from_base and base[current_lead(ped)] ~= nil then base[current_lead(ped)]
        else read_ped_pieces(ped)
    if pieces == nil then
        return false
    end

    snapshot_original_if_needed(ped, pieces)

    local c = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
    if type(c) ~= "number" then
        return false
    end
    j.coll = c
    local given: { [string]: boolean } = {}
    local taken: { [string]: boolean } = {}
    j.given, j.taken = given, taken

    for _, p in pieces do
        local strip = j.full == nil and (should_strip(j.slot, p) or (j.shave == true and should_strip("beard", p)))
        if not strip and j.extras ~= nil then
            for _, x in j.extras do
                if should_strip(x.slot, p) then
                    strip = true
                    break
                end
            end
        end
        if strip then
            taken[item_hex(p)] = true
        else
            given[item_hex(p)] = true
            call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", c, p)
        end
    end

    if j.slot == "restore" and j.restore_pieces ~= nil then
        for _, rp in j.restore_pieces do
            call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", c, rp)
        end
    elseif j.entry ~= nil then
        local took = call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", c, piece_str(j.entry))
        if took ~= true then
            return false
        end
        for _, p in j.entry.also or {} do
            call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", c, p)
        end
        if j.extras ~= nil then
            for _, x in j.extras do
                if call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", c, piece_str(x.entry)) ~= true then
                    log("el juego no aceptó " .. x.entry.name .. " en " .. j.label)
                end
            end
        end
    end

    return call("VISE::_LOAD_OUTFIT_COLLECTION", "i32->b", c) == true
end

-- Lleva puesto lo elegido, tal cual o ya convertido en sus piezas?
local function wears(e: Entry, on: { [string]: boolean }): boolean
    if on[e.item] then
        return true
    end
    if e.real == nil or #e.real == 0 then
        return false
    end
    for _, id in e.real do
        if not on[id] then
            return false
        end
    end
    return true
end

local unpack_kits: ((ped: string, j: Job, pieces: { string }) -> ())? = nil

local function verify_applied(j: Job, ped: string): (string, string?)
    local e = j.entry
    if e == nil then
        return "ok", nil
    end
    local pieces = read_ped_pieces(ped)
    if pieces == nil then
        return "ok", nil
    end
    if unpack_kits ~= nil then
        unpack_kits(ped, j, pieces)
    end
    local now: { [string]: boolean } = {}
    for _, p in pieces do
        now[item_hex(p)] = true
    end
    if wears(e, now) then
        return "ok", nil
    end
    local slot_set = if j.slot == "hair" then HAIR_SET elseif j.slot == "color" then COLOR_SET else BEARD_SET
    local other_found: string? = nil
    for _, p in pieces do
        local it = item_hex(p)
        if it == e.item then
            return "ok", nil
        end
        if slot_set[it] then
            other_found = it
        end
    end
    if other_found ~= nil then
        return "overridden", other_found
    end
    return "dropped", nil
end

local function finish_job(j: Job, status: string, detail: string?)
    local cb = j.on_done
    release_job(j)
    job = nil
    if cb ~= nil then
        cb(status, detail)
    end
end

local function start_apply(
    slot: string,
    entry: Entry?,
    label: string,
    silent: boolean?,
    on_done: ((status: string, detail: string?) -> ())?
)
    if job ~= nil then
        release_job(job)
        job = nil
    end
    if entry ~= nil and slot == "hair" then
        HAIR_SET[entry.item] = true
        for _, p in entry.also or {} do
            HAIR_SET[item_hex(p)] = true
        end
    end
    local needs_stream = (entry ~= nil and entry.model ~= nil and entry.kit ~= nil)
    job = {
        slot = slot,
        entry = entry,
        restore_pieces = nil,
        step = if needs_stream then "request" else "build",
        waited = 0,
        label = label,
        silent = silent == true,
        on_done = on_done,
    }
end

local commit: (ped: string, pick: any) -> ()
local forget: (lead: string) -> ()

local function start_restore(ped: string)
    selftest = nil
    local lead = current_lead(ped)
    forget(lead)
    local snap = original_hair[lead]
    if snap == nil or #snap == 0 then
        notify("Peinados: todavía no has cambiado el peinado original.")
        return
    end
    if job ~= nil then
        release_job(job)
        job = nil
    end
    job = {
        slot = "restore",
        entry = nil,
        restore_pieces = snap,
        step = "build",
        waited = 0,
        label = "Peinado original",
        silent = false,
        on_done = function()
            local p = current_ped()
            if p ~= nil then
                commit(p, nil)
            end
        end,
    }
end

local function step_job(dt: number, ped: string)
    local j = job
    if j == nil then
        return
    end
    j.waited += dt
    if j.waited > GIVE_UP_SECONDS then
        log("timeout aplicando " .. j.label)
        if not j.silent then
            notify("No se pudo aplicar (tiempo agotado): " .. j.label)
        end
        finish_job(j, "timeout", nil)
        return
    end

    if j.step == "request" and j.entry ~= nil and j.entry.model ~= nil and j.entry.kit ~= nil then
        local req = call("VISE::_REQUEST_MODEL_OUTFIT", "u64,u32->h", j.entry.model, j.entry.kit)
        if type(req) ~= "string" or req == NONE16 then
            j.step = "build"
        else
            j.request = req
            j.step = "streaming"
        end
    elseif j.step == "streaming" then
        if call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", j.request) == true then
            j.step = "build"
        end
    elseif j.step == "build" then
        if build_look(j, ped) then
            j.step = "loading"
        else
            log("el juego rechazó " .. j.label)
            if not j.silent then
                notify("Este personaje no aceptó: " .. j.label)
            end
            finish_job(j, "rejected", nil)
        end
    elseif j.step == "loading" then
        j.look = j.look or call("MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION", "i32->h", j.coll)
        if j.look ~= nil and call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", j.look) == true then
            call("INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED", "h,h,b->b", ped, j.look, false)
            if j.mate ~= nil then
                -- lo del acompanante se conserva aparte de lo del jugador
                if j.request ~= nil then
                    local old = held_mate[j.slot]
                    held_mate[j.slot] = j.request
                    j.request = nil
                    if old ~= nil then
                        drop_request(old)
                    end
                end
            elseif j.slot == "hair" then
                hold_shown(j.request)
                j.request = nil
            elseif j.slot == "beard" and j.request ~= nil then
                drop_request(held_beard)
                held_beard = j.request
                j.request = nil
            elseif j.slot == "restore" and j.preview then
                hold_shown(held_kept)
            end
            release_job(j)
            if j.entry ~= nil then
                j.step = "verify"
                j.waited = 0
            else
                log("aplicado: " .. j.label)
                if not j.silent then
                    notify("Aplicado: " .. j.label)
                end
                finish_job(j, "ok", nil)
            end
        end
    elseif j.step == "verify" then
        if j.waited >= (if j.preview then 0.25 else VERIFY_WAIT_SECONDS) then
            local status, detail = verify_applied(j, ped)
            local who = lead_name(current_lead(ped))
            if status == "ok" then
                if j.entry ~= nil and not j.preview and j.mate == nil then
                    last_applied[j.slot] = j.entry
                end
                log(string.format("OK: %s (%s) confirmado en %s", j.label, tostring(j.entry and j.entry.item), who))
                local missing = false
                if j.extras ~= nil then
                    local now = read_ped_pieces(ped)
                    if now ~= nil then
                        local worn: { [string]: boolean } = {}
                        for _, p in now do
                            worn[item_hex(p)] = true
                        end
                        for _, x in j.extras do
                            if not wears(x.entry, worn) then
                                missing = true
                                log("FALTA en " .. j.label .. ": " .. x.entry.name)
                                if not j.preview then
                                    notify("Peinado puesto, pero no se aplicó: " .. x.entry.name, 4.0)
                                end
                            end
                        end
                    end
                end
                if not j.silent and not missing then
                    notify("Aplicado: " .. j.label)
                end
            elseif status == "overridden" then
                log(string.format(
                    "BLOQUEADO (otro mod): %s (%s) fue reemplazado por %s en %s",
                    j.label, tostring(j.entry and j.entry.item), tostring(detail), who
                ))
                if not j.silent then
                    if not warned_modmee then
                        warned_modmee = true
                        notify("El juego u otro mod volvió a poner el peinado anterior.", 5.0)
                    else
                        notify("El peinado anterior volvió a ponerse.", 3.5)
                    end
                end
            else
                log(string.format("NO COMPATIBLE: %s (%s) no apareció en %s", j.label, tostring(j.entry and j.entry.item), who))
                if not j.silent then
                    notify("No compatible con " .. who .. ": " .. j.label)
                end
            end
            finish_job(j, status, detail)
        end
    end
end

-- ---------------------------------------------------------------------------
-- Auto-test bajo demanda (solo cuando el usuario elige "Probar todos")
-- ---------------------------------------------------------------------------

local function start_selftest(ped: string)
    local lead = current_lead(ped)
    local list = if lead == "L" then LUCIA_HAIRS else JASON_HAIRS
    selftest = {
        list = list,
        slot = "hair",
        index = 1,
        ok_count = 0,
        modmee_count = 0,
        fail_count = 0,
        wait_next = 0,
    }
    log(string.format("auto-test iniciado para %s (%d peinados)", lead_name(lead), #list))
    notify(string.format("Probando %d peinados de %s...", #list, lead_name(lead)), 3.0)
end

local function step_selftest(dt: number, ped: string)
    local st = selftest
    if st == nil or job ~= nil then
        return
    end
    st.wait_next -= dt
    if st.wait_next > 0 then
        return
    end
    if st.index > #st.list then
        local summary = string.format(
            "Auto-test: %d OK, %d bloqueados, %d no compatibles",
            st.ok_count, st.modmee_count, st.fail_count
        )
        log(summary)
        notify(summary, 5.0)
        selftest = nil
        return
    end
    local entry = st.list[st.index]
    st.index += 1
    st.wait_next = 0.25
    start_apply(st.slot, entry, entry.name, true, function(status: string, _detail: string?)
        if selftest == nil then return end
        if status == "ok" then
            selftest.ok_count += 1
        elseif status == "overridden" then
            selftest.modmee_count += 1
        else
            selftest.fail_count += 1
        end
    end)
end

-- ---------------------------------------------------------------------------
-- Reconocer pelo y barba de cualquier personaje por las etiquetas del juego
-- ---------------------------------------------------------------------------

-- "hairstyles" agrupa pelo, cejas y pestanas (lo que se dibuja con hebras).
local GROUP_TAGS = { "hairstyles", "hair" }
local BROW_TAGS = { "brows", "eyebrows", "eyebrow", "brow", "lashes", "eyelashes", "eyelash" }
local BEARD_TAGS = { "beards", "beard", "facial_hair", "facialhair", "stubble", "mustaches", "chesthair", "chest_hair", "bodyhair", "body_hair" }

-- Piezas que comparten muchos NPC de peinado distinto: cejas o pestanas.
local NOT_HAIR: { [string]: boolean } = { ED030E9A = true, DC8C5595 = true, ["803BAB3D"] = true }

-- Lo que Lucia y Jason llevan siempre de cuerpo (cara, cejas, pestanas...).
local BODY: { [string]: { string } } = { L = {}, J = {} }
local BODY_SET: { [string]: boolean } = {}
for lead, text in {
    L = "07D27AF3 09EE558B 1058A252 117D2B10 144E6EE3 18CD978D 20B0FCC8 2E50B2E8 343C3D48 3556A951 446B58A5 492EEE75 49400CA6 5305781B 5BA5864B 6539DB49 72C83830 776B20B8 9A20772D 9B098D4E 9D40F390 9DF06B83 ADB206B7 C4A50FF5 C59B1098 DAF6AC13 DC09F658",
    J = "025F155A 0A10293E 1AA4451F 1FFA54DC 25789079 32FE9E34 38C92BD2 404369B4 4763F298 55A08B23 5D08BCE5 6F26D753 76978833 7D49E472 879757F2 90355D25 97CEA2B6 9B355F82 9BB292B4 AF03009B AF85056D B2024167 B543C553 B9BAB173 BB795106 BDBFEF4D BF43D9DD C8C73DA0",
} do
    for id in string.gmatch(text, "%x+") do
        table.insert(BODY[lead], id)
        BODY_SET[id] = true
    end
end

-- Las piezas de un personaje que llevan la etiqueta.
local function tagged(ped: string, pieces: { string }, tag: string): { string }
    local c = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
    if type(c) ~= "number" then
        return {}
    end
    local out: { string } = {}
    if call("MISC::_COPY_PED_OUTFIT_TO_COLLECTION", "h,i32->b", ped, c) == true then
        local h = vise.joaat(tag)
        local taken = 0
        while taken < 12 and call("MISC::_REMOVE_OUTFIT_COLLECTION_ITEMS_WITH_TAG", "i32,u32->b", c, h) == true do
            taken += 1
        end
        if taken > 0 then
            local left: { [string]: boolean } = {}
            for _, p in pieces_of(c) do
                left[p] = true
            end
            for _, p in pieces do
                if not left[p] then
                    table.insert(out, p)
                end
            end
        end
    end
    call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", c)
    return out
end

-- Una pieza suelta: lleva la etiqueta?
local function piece_has_tag(piece: string, tag: string): boolean
    local c = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
    if type(c) ~= "number" then
        return false
    end
    local has = call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", c, piece) == true
        and call("MISC::_REMOVE_OUTFIT_COLLECTION_ITEMS_WITH_TAG", "i32,u32->b", c, vise.joaat(tag)) == true
    call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", c)
    return has
end

local function group_of(ped: string, pieces: { string }): { string }
    for _, tag in GROUP_TAGS do
        local list = tagged(ped, pieces, tag)
        if #list > 0 then
            return list
        end
    end
    return {}
end

local function with_tags(ped: string, pieces: { string }, tags: { string }): { [string]: string }
    local out: { [string]: string } = {}
    for _, tag in tags do
        for _, p in tagged(ped, pieces, tag) do
            out[p] = tag
        end
    end
    return out
end

local function beard_of(ped: string, pieces: { string }): { string }
    local out: { string } = {}
    for _, p in pieces do
        if BEARD_SET[item_hex(p)] then
            table.insert(out, p)
        end
    end
    if #out == 0 then
        local group: { [string]: boolean } = {}
        for _, p in group_of(ped, pieces) do
            group[p] = true
        end
        for p, tag in with_tags(ped, pieces, { "beards", "beard", "facial_hair", "facialhair", "stubble" }) do
            if group[p] and not COLOR_SET[item_hex(p)] and not HAIR_SET[item_hex(p)] then
                table.insert(out, p)
            end
        end
    end
    return out
end

-- El pelo de un personaje. Devuelve sus piezas (vacio: no lleva pelo) y como se
-- supo. Si el juego no deja separar pelo de cejas, van juntas: asi nunca queda calvo.
local function hair_of(ped: string, pieces: { string }, npc: boolean?): ({ string }, string)
    local out: { string } = {}
    for _, p in pieces do
        local it = item_hex(p)
        if (if npc then KNOWN_HAIR else HAIR_SET)[it] and not BODY_SET[it] and not NOT_HAIR[it] then
            table.insert(out, p)
        end
    end
    if #out > 0 then
        return out, "conocido"
    end
    local group = group_of(ped, pieces)
    local brows = with_tags(ped, pieces, BROW_TAGS)
    local beards = with_tags(ped, pieces, BEARD_TAGS)
    local strands, told = 0, false
    local notes: { string } = {}
    for _, p in group do
        local it = item_hex(p)
        if not COLOR_SET[it] and not BEARD_SET[it] and beards[p] == nil then
            strands += 1
            if brows[p] ~= nil then
                told = true
            elseif not NOT_HAIR[it] and not BODY_SET[it] then
                table.insert(out, p)
            end
        end
        table.insert(notes, it .. "=" .. (brows[p] or beards[p] or "?"))
    end
    local how = table.concat(notes, " ")
    if #out > 1 then
        local only: { string } = {}
        local h: { [string]: boolean } = {}
        for _, p in tagged(ped, pieces, "hair") do
            h[p] = true
        end
        for _, p in out do
            if h[p] then
                table.insert(only, p)
            end
        end
        if #only > 0 and #only < #out then
            out = only
            how ..= " (por hair)"
        end
    end
    -- pelo + cejas + pestanas son tres; con menos, y sin saber cual es cual, va calvo
    if not told and strands < 3 then
        return {}, how .. " (sin pelo)"
    end
    return out, how
end

-- Lo nuevo que lleva el personaje y que nadie le dio: las piezas reales de los
-- paquetes de barberia. Se apuntan en cada uno y se aprenden para poder quitarlas.
unpack_kits = function(ped: string, j: Job, pieces: { string })
    local given = j.given
    if given == nil or j.entry == nil then
        return
    end
    local on: { [string]: boolean } = {}
    local fresh: { [string]: boolean } = {}
    local any = false
    for _, p in pieces do
        local it = item_hex(p)
        on[it] = true
        if not given[it] and not BODY_SET[it] then
            fresh[it] = true
            any = true
        end
    end
    if not any then
        return
    end
    local wanted: { { slot: string, entry: Entry } } = { { slot = j.slot, entry = j.entry } }
    for _, x in j.extras or {} do
        table.insert(wanted, x)
        fresh[x.entry.item] = nil
    end
    fresh[j.entry.item] = nil
    for _, x in wanted do
        if on[x.entry.item] or (x.slot ~= "beard" and x.slot ~= "hair") then
            continue
        end
        local real: { string } = {}
        local brows = with_tags(ped, pieces, BROW_TAGS)
        local beards = with_tags(ped, pieces, BEARD_TAGS)
        for _, p in group_of(ped, pieces) do
            local it = item_hex(p)
            -- lo que ya llevaba no cuenta: es el juego vistiendolo otra vez. En el
            -- menu si, porque una barba de barberia puede ser la misma que tenia.
            local old = j.taken ~= nil and j.taken[it] and not (x.slot == "beard" and j.from_base)
            if fresh[it] and not old and brows[p] == nil and not COLOR_SET[it] then
                local is_beard = beards[p] ~= nil or BEARD_SET[it] == true
                if is_beard == (x.slot == "beard") then
                    table.insert(real, it)
                end
            end
        end
        if #real > 0 then
            x.entry.real = real
            local set = if x.slot == "beard" then BEARD_SET else HAIR_SET
            for _, id in real do
                set[id] = true
            end
            log(x.entry.name .. " = " .. table.concat(real, " "))
        end
    end
end

-- Las cejas o pestanas de siempre que le falten al personaje.
local function missing_brows(ped: string, pieces: { string }): { string }
    local lead = current_lead(ped)
    local list = BODY[lead]
    if list == nil then
        return {}
    end
    local on: { [string]: boolean } = {}
    for _, p in pieces do
        on[item_hex(p)] = true
    end
    local lost: { string } = {}
    local kept = 0
    for _, id in list do
        local p = "0x44E21C90" .. id
        if on[id] then
            continue
        end
        if piece_has_tag(p, "hairstyles") or piece_has_tag(p, "brows") or piece_has_tag(p, "lashes") then
            table.insert(lost, p)
        end
    end
    if #lost == 0 then
        return {}
    end
    -- otras cejas puestas en la barberia cuentan: solo se repone lo que falta de verdad
    local others = 0
    for _, p in group_of(ped, pieces) do
        local it = item_hex(p)
        if not HAIR_SET[it] and not COLOR_SET[it] and not BEARD_SET[it] then
            if BODY_SET[it] then
                kept += 1
            else
                others += 1
            end
        end
    end
    while #lost > 0 and others > 0 do
        table.remove(lost)
        others -= 1
    end
    return lost
end

-- ---------------------------------------------------------------------------
-- El look confirmado (al que se vuelve cuando la vista previa no se acepta)
-- ---------------------------------------------------------------------------

local function keep_look(ped: string)
    local pieces = read_ped_pieces(ped)
    if pieces == nil then
        return
    end
    -- un peinado que no esta en las listas se aprende, para poder cambiarlo
    local hair, how = hair_of(ped, pieces)
    if how ~= "conocido" and #hair == 1 then
        HAIR_SET[item_hex(hair[1])] = true
    end
    if current_lead(ped) == "J" then
        for _, p in beard_of(ped, pieces) do
            if not BODY_SET[item_hex(p)] then
                BEARD_SET[item_hex(p)] = true
            end
        end
    end
    snapshot_original_if_needed(ped, pieces)
    base[current_lead(ped)] = pieces
end

-- Devuelve las cejas o pestanas perdidas. true si habia algo que arreglar.
local function repair(ped: string): boolean
    local pieces = read_ped_pieces(ped)
    if pieces == nil or job ~= nil then
        return false
    end
    local lost = missing_brows(ped, pieces)
    if #lost == 0 then
        return false
    end
    local all = table.clone(pieces)
    for _, p in lost do
        table.insert(all, p)
    end
    log("faltaban cejas o pestanas en " .. lead_name(current_lead(ped)) .. ": " .. table.concat(lost, " "))
    base[current_lead(ped)] = all
    job = {
        slot = "restore", entry = nil, restore_pieces = nil, full = all, step = "build", waited = 0,
        label = "cejas", silent = true, preview = false, on_done = nil,
    }
    return true
end

-- ---------------------------------------------------------------------------
-- Peinado de un NPC por su nombre: el juego crea a esa persona escondida, se
-- lee su pelo y se borra. Lo leido se recuerda.
-- ---------------------------------------------------------------------------

type NpcHair = { item: string, variant: string, outfit: number, beard: string?, also: { string }? }
type NpcJob = {
    name: string,
    label: string,
    step: string, -- "spawn" | "read" | "wear"
    t: number,
    req: number?,
    ped: string?,
    preview: boolean,
    fresh: boolean,
    on_done: ((ok: boolean) -> ())?,
}

local npc_cache: { [string]: NpcHair } = {}
local npc_job: NpcJob? = nil
local npc_orphans: { { req: number, t: number } } = {}
local copy_beard = vise.storage.get("copy_beard") ~= false

do
    local saved = vise.storage.get("npc_hair")
    if type(saved) == "table" then
        for k, v in pairs(saved :: any) do
            if type(k) == "string" and type(v) == "table" and type(v.item) == "string"
                and type(v.variant) == "string" and type(v.outfit) == "number" then
                npc_cache[k] = v
                HAIR_SET[v.item] = true
                if type(v.also) ~= "table" then
                    v.also = nil
                end
                if type(v.beard) == "string" then
                    BEARD_SET[item_hex(v.beard)] = true
                end
            end
        end
    end
end

local kept_npcs: { [string]: NpcHair } = {}
for k, v in npc_cache do
    kept_npcs[k] = v
end

-- Los favoritos de la v2.0 se guardaban sin las piezas extra del peinado: si aun
-- se recuerda a ese NPC, se completan.
for _, f in favorites do
    if f.also == nil and f.model ~= nil then
        for name, d in kept_npcs do
            if d.also ~= nil and d.item == f.item and d.variant == f.variant
                and string.upper(vise.mm3_64(name)) == string.upper(f.model) then
                f.also = d.also
                break
            end
        end
    end
end

-- Hombre o mujer segun el juego. nil cuando no se puede saber (la respuesta para
-- el propio personaje tiene que ser la correcta para fiarse de ella).
local function is_male(h: string): boolean?
    local v = call("PED::IS_PED_MALE", "h->b", h)
    return if type(v) == "boolean" then v else nil
end

local function fits_lead(h: string, ped: string): boolean?
    local lead = current_lead(ped)
    local mine, theirs = is_male(ped), is_male(h)
    if lead == "U" or mine == nil or theirs == nil or mine ~= (lead == "J") then
        return nil
    end
    return theirs == mine
end

-- Lo aprendido de los personajes cuyo nombre no lo dice: "m" o "f".
local learned: { [string]: string } = {}
local UNSURE: { [string]: boolean } = {}
if okn and type(NPCS) == "table" and type(NPCS.story_x) == "string" then
    for n in string.gmatch(NPCS.story_x, "%S+") do
        UNSURE[n] = true
    end
end
do
    local v = vise.storage.get("npc_sex")
    if type(v) == "table" then
        for k, x in pairs(v :: any) do
            if type(k) == "string" and UNSURE[k] and (x == "m" or x == "f") then
                learned[k] = x
            end
        end
    end
end

local function learn(name: string, male: boolean)
    local x = if male then "m" else "f"
    if learned[name] ~= x then
        learned[name] = x
        pcall(vise.storage.set, "npc_sex", learned)
    end
end

local function delete_ped(h: string)
    if call("ENTITY::DOES_ENTITY_EXIST", "h->b", h) ~= true then
        return
    end
    call("ENTITY::SET_ENTITY_AS_MISSION_ENTITY", "h,b,b->", h, true, true)
    pcall(vise.native.call, "PED::DELETE_PED", "buf->", buffer.fromstring(h))
    if call("ENTITY::DOES_ENTITY_EXIST", "h->b", h) == true then
        pcall(vise.native.call, "ENTITY::DELETE_ENTITY", "buf->", buffer.fromstring(h))
    end
end

local function end_npc(ok: boolean, why: string?)
    local n = npc_job
    if n == nil then
        return
    end
    npc_job = nil
    if n.ped ~= nil then
        delete_ped(n.ped)
    end
    if n.req ~= nil then
        table.insert(npc_orphans, { req = n.req, t = 0 })
    end
    if why ~= nil then
        log("NPC " .. n.name .. ": " .. why)
        notify(n.label .. ": " .. why, 2.2)
    end
    if n.on_done ~= nil then
        n.on_done(ok)
    end
end

-- Una persona que llego cuando ya no se esperaba: se borra.
local function step_orphans(dt: number)
    for i = #npc_orphans, 1, -1 do
        local o = npc_orphans[i]
        o.t += dt
        local ok, state, ent = pcall(vise.native.call, "VISE::_CREATE_RESULT", "u32->i32,h", o.req)
        if ok and state == 2 and type(ent) == "string" then
            delete_ped(ent)
        end
        if not ok or state ~= 1 or o.t > 20 then
            call("VISE::_CREATE_RELEASE", "u32->", o.req)
            table.remove(npc_orphans, i)
        end
    end
end

local function start_npc(name: string, label: string, preview: boolean, fresh: boolean, on_done: ((ok: boolean) -> ())?)
    npc_job = {
        name = name,
        label = label,
        step = if npc_cache[name] ~= nil and not fresh then "wear" else "spawn",
        t = 0,
        req = nil,
        ped = nil,
        preview = preview,
        fresh = fresh,
        on_done = on_done,
    }
end

local function player_place(ped: string): (number?, number, number, number)
    local ok, x, y, z = pcall(vise.native.call, "ENTITY::GET_ENTITY_COORDS", "h,b->v3", ped, true)
    local h = call("ENTITY::GET_ENTITY_HEADING", "h->f32", ped)
    if not ok or type(x) ~= "number" or type(h) ~= "number" then
        return nil, 0, 0, 0
    end
    return x, y, z, h
end

local cam_turn = 0 -- hacia donde mira la camara, radianes alrededor del personaje

local function npc_entry(n: NpcJob, d: NpcHair): Entry
    return {
        name = n.label,
        item = d.item,
        variant = d.variant,
        model = vise.mm3_64(n.name),
        kit = if d.outfit ~= 0 then d.outfit else nil,
        also = d.also,
    }
end

-- Lo que no sirve se quita de las listas para siempre.
local hidden: { [string]: boolean } = {}
do
    local v = vise.storage.get("hidden")
    if type(v) == "string" then
        for k in string.gmatch(v, "%S+") do
            hidden[k] = true
        end
    end
end

-- Los que quito el jugador a mano: son los unicos que se pueden devolver.
local by_hand: { [string]: boolean } = {}
do
    local v = vise.storage.get("hidden_by_hand")
    if type(v) == "string" then
        for k in string.gmatch(v, "%S+") do
            by_hand[k] = hidden[k]
        end
    end
end
local first_by_hand = vise.storage.get("hidden_by_hand") == nil

local drop_row: ((key: string) -> ())? = nil

local function save_keys(where: string, set: { [string]: boolean })
    local keys: { string } = {}
    for k in set do
        table.insert(keys, k)
    end
    table.sort(keys)
    pcall(vise.storage.set, where, table.concat(keys, " "))
end

-- La v2.0 no apuntaba quien quito cada uno: se pueden devolver todos (los calvos
-- se vuelven a quitar solos al pasar por ellos).
if first_by_hand then
    for k in hidden do
        by_hand[k] = true
    end
    save_keys("hidden_by_hand", by_hand)
end

local function count_by_hand(): number
    local n = 0
    for _ in by_hand do
        n += 1
    end
    return n
end

local function bring_back()
    for k in by_hand do
        hidden[k] = nil
    end
    table.clear(by_hand)
    save_keys("hidden", hidden)
    save_keys("hidden_by_hand", by_hand)
end

local function hide(key: string, hand: boolean?)
    hidden[key] = true
    save_keys("hidden", hidden)
    if hand then
        by_hand[key] = true
        save_keys("hidden_by_hand", by_hand)
    end
    if drop_row ~= nil then
        drop_row(key)
    end
end

local function step_npc(dt: number, ped: string)
    local n = npc_job
    if n == nil then
        return
    end
    n.t += dt
    if n.step == "spawn" then
        if n.req == nil then
            local x, y, z, h = player_place(ped)
            if x == nil then
                end_npc(false, "no se pudo leer tu posicion")
                return
            end
            -- detras de la camara, a 9 m
            local a = h + cam_turn
            local ok, req = pcall(vise.native.call, "VISE::_CREATE_PED_TRACKED", "u64,v3,f32->u32",
                vise.mm3_64(n.name), x - math.sin(a) * 9, y + math.cos(a) * 9, z, h)
            if not ok or type(req) ~= "number" or req == 0 then
                end_npc(false, "el juego no lo pudo cargar")
                return
            end
            n.req = req
        else
            local ok, state, ent = pcall(vise.native.call, "VISE::_CREATE_RESULT", "u32->i32,h", n.req)
            if ok and state == 2 and type(ent) == "string" then
                n.ped = ent
                call("ENTITY::SET_ENTITY_VISIBLE", "h,b->", ent, false)
                call("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", ent, true)
                call("VISE::_CREATE_RELEASE", "u32->", n.req)
                n.req = nil
                n.step, n.t = "read", 0
            elseif not ok or state ~= 1 or n.t > 10 then
                end_npc(false, "el juego no lo pudo cargar")
            end
        end
    elseif n.step == "read" then
        if n.t < 0.35 or n.ped == nil then
            return
        end
        local fits = fits_lead(n.ped, ped)
        if fits ~= nil then
            if UNSURE[n.name] then
                learn(n.name, fits == (current_lead(ped) == "J"))
            end
            if not fits then
                end_npc(false, if current_lead(ped) == "J" then "es mujer, va en la lista de Lucia" else "es hombre, va en la lista de Jason")
                return
            end
        end
        local pieces = read_ped_pieces(n.ped)
        local hair: { string }, how = {}, "sin piezas"
        if pieces ~= nil then
            hair, how = hair_of(n.ped, pieces, true)
        end
        if #hair == 0 then
            if n.t > 1.5 then
                local name = n.name
                log("NPC " .. name .. " sin pelo: " .. how)
                end_npc(false, "no lleva peinado: lo quito de la lista")
                hide(name)
            end
            return
        end
        local outfit = call("PED::_GET_EQUIPPED_OUTFIT_FOR_PED", "h->i32", n.ped)
        if type(outfit) ~= "number" then
            outfit = 0
        elseif outfit < 0 then
            outfit += 4294967296
        end
        local beard = beard_of(n.ped, pieces :: { string })
        local d: NpcHair = {
            item = item_hex(hair[1]),
            variant = variant_hex(hair[1]),
            outfit = outfit,
            beard = beard[1],
            also = if #hair > 1 then { table.unpack(hair, 2) } else nil,
        }
        log(string.format("NPC %s: pelo %s | %s | barba %s, traje %08X", n.name,
            table.concat(hair, " "), how, tostring(beard[1]), outfit))
        if d.beard ~= nil then
            BEARD_SET[item_hex(d.beard)] = true
        end
        npc_cache[n.name] = d
        n.step, n.t = "wear", 0
    elseif n.step == "wear" then
        local d = npc_cache[n.name]
        if d == nil then
            end_npc(false, "no se pudo leer")
            return
        end
        n.step = "waiting"
        local entry = npc_entry(n, d)
        start_apply("hair", entry, entry.name, true, function(status: string)
            if npc_job == n then
                end_npc(status == "ok", if status == "ok" then nil else "este peinado no le sirve a tu personaje")
            end
        end)
        if job ~= nil then
            job.preview = n.preview
            job.from_base = true
            if copy_beard and d.beard ~= nil and current_lead(ped) == "J" then
                job.extras = { { slot = "beard", entry = {
                    name = "barba de " .. n.label,
                    item = item_hex(d.beard),
                    variant = variant_hex(d.beard),
                } } }
            end
        end
    elseif n.step == "waiting" and n.t > GIVE_UP_SECONDS + 3 then
        end_npc(false, "tardo demasiado")
    end
end

-- ---------------------------------------------------------------------------
-- Camara de barberia (solo con el menu abierto)
-- ---------------------------------------------------------------------------

local CAM_VIEWS = { "Cara", "Lado", "Espalda", "Otro lado", "Normal del juego" }
local CAM_TURN = { 0.35, math.pi / 2, math.pi, -math.pi / 2 }
local cam_view = 1
do
    local v = vise.storage.get("cam_view")
    if type(v) == "number" and v >= 1 and v <= #CAM_VIEWS then
        cam_view = math.floor(v)
    end
    cam_turn = CAM_TURN[cam_view] or 0
end
local cam: number? = nil

local function stop_cam()
    local c = cam
    if c == nil then
        return
    end
    cam = nil
    call("CAMERA::RENDER_SCRIPT_CAMS", "b,b,i32,b,b,i32->", false, false, 0, true, false, 0)
    call("CAMERA::SET_CAM_ACTIVE", "i32,b->", c, false)
    call("CAMERA::DESTROY_CAM", "i32,b->", c, false)
end

local function step_cam(ped: string, open: boolean)
    if not open or CAM_TURN[cam_view] == nil or call("PED::IS_PED_IN_ANY_VEHICLE", "h,b->b", ped, false) == true then
        stop_cam()
        return
    end
    local x, y, z, h = player_place(ped)
    if x == nil then
        stop_cam()
        return
    end
    cam_turn = CAM_TURN[cam_view]
    local a = h + cam_turn
    local cx, cy, cz = x - math.sin(a) * 1.25, y + math.cos(a) * 1.25, z + 0.66
    -- mira al personaje, un poco a su izquierda: el menu tapa ese lado
    local yaw = a + math.pi + 0.2
    if cam == nil then
        local ok, c = pcall(vise.native.call, "CAMERA::CREATE_CAMERA_WITH_PARAMS", "u32,v3,v3,f32,b,i32->i32",
            0x397ED48C, cx, cy, cz, -0.03, 0, yaw, 42.0, true, 2)
        if not ok or type(c) ~= "number" or c == 0 then
            log("la camara no se pudo crear: " .. tostring(c))
            cam_view = #CAM_VIEWS
            return
        end
        cam = c
        call("CAMERA::SET_CAM_ACTIVE", "i32,b->", c, true)
        call("CAMERA::RENDER_SCRIPT_CAMS", "b,b,i32,b,b,i32->", true, false, 0, true, false, 0)
    else
        call("CAMERA::SET_CAM_COORD", "i32,v3,b->", cam, cx, cy, cz, true)
        call("CAMERA::SET_CAM_ROT", "i32,v3,i32,b->", cam, -0.03, 0, yaw, 2, true)
    end
end

-- ---------------------------------------------------------------------------
-- Vista previa en vivo
-- ---------------------------------------------------------------------------

type Pick = { kind: string, slot: string?, entry: Entry?, style: Style?, npc: string?, label: string, fav: SavedFav? }

local PREVIEW_WAIT = 0.35
local PREVIEW_WAIT_NPC = 0.6
local live = vise.storage.get("live_preview") ~= false
local active_menu: any = nil
local hover: Pick? = nil
local hover_t = 0
local shown: any = nil -- lo que lleva puesto sin confirmar (nil: el look confirmado)
local shown_ok = false
local fail_restore = false

-- Lo elegido para siempre, por personaje. beard = false: afeitado.
type SavedLook = { hair: Entry?, color: Entry?, beard: any }
local looks: { [string]: SavedLook } = {}
local keep_on = vise.storage.get("keep_look") ~= false

local function read_entry(v: any): Entry?
    if type(v) ~= "table" or type(v.item) ~= "string" or type(v.variant) ~= "string" then
        return nil
    end
    return {
        name = if type(v.name) == "string" then (string.gsub(v.name, "^Aa ", "")) else v.item,
        item = v.item,
        variant = v.variant,
        model = if type(v.model) == "string" then v.model else nil,
        kit = if type(v.kit) == "number" then v.kit else nil,
        also = if type(v.also) == "table" then v.also else nil,
        real = if type(v.real) == "table" then v.real else nil,
    }
end

do
    local v = vise.storage.get("looks")
    if type(v) == "table" then
        for _, lead in { "J", "L" } do
            local l = (v :: any)[lead]
            if type(l) == "table" then
                local look: SavedLook = {
                    hair = read_entry(l.hair),
                    color = read_entry(l.color),
                    beard = if l.beard == false then false else read_entry(l.beard),
                }
                if look.hair ~= nil then
                    HAIR_SET[look.hair.item] = true
                    for _, id in look.hair.real or {} do
                        HAIR_SET[id] = true
                    end
                end
                if look.color ~= nil then
                    COLOR_SET[look.color.item] = true
                end
                if type(look.beard) == "table" then
                    BEARD_SET[look.beard.item] = true
                    for _, id in look.beard.real or {} do
                        BEARD_SET[id] = true
                    end
                end
                looks[lead] = look
            end
        end
    end
end

local function save_looks()
    local ok, done = pcall(vise.storage.set, "looks", looks)
    if not ok or done == false then
        log("no se pudo guardar el look: " .. tostring(done))
        notify("El peinado esta puesto, pero no se pudo guardar.", 4.0)
    end
end

forget = function(lead: string)
    if looks[lead] ~= nil then
        looks[lead] = nil
        save_looks()
    end
end

-- Guarda del estilo solo lo que el personaje lleva puesto de verdad.
local function remember(ped: string, parts: { { slot: string, entry: Entry } })
    local lead = current_lead(ped)
    local pieces = read_ped_pieces(ped)
    if (lead ~= "J" and lead ~= "L") or pieces == nil then
        return
    end
    local on: { [string]: boolean } = {}
    for _, p in pieces do
        on[item_hex(p)] = true
    end
    local look = looks[lead] or {}
    for _, x in parts do
        if wears(x.entry, on) then
            (look :: any)[x.slot] = x.entry
        end
    end
    looks[lead] = look
    save_looks()
end

commit = function(ped: string, pick: Pick?)
    keep_look(ped)
    keep_shown()
    shown, shown_ok = nil, false
    if pick == nil then
        return
    end
    local parts: { { slot: string, entry: Entry } } = {}
    if pick.kind == "npc" and pick.npc ~= nil then
        local d = npc_cache[pick.npc]
        if d ~= nil then
            kept_npcs[pick.npc] = d
            pcall(vise.storage.set, "npc_hair", kept_npcs)
            local model = vise.mm3_64(pick.npc)
            local kit = if d.outfit ~= 0 then d.outfit else nil
            local e: Entry = { name = pick.label, item = d.item, variant = d.variant, model = model, kit = kit, also = d.also }
            last_applied["hair"] = e
            table.insert(parts, { slot = "hair", entry = e })
            if copy_beard and d.beard ~= nil and current_lead(ped) == "J" then
                table.insert(parts, { slot = "beard", entry = {
                    name = "barba de " .. pick.label,
                    item = item_hex(d.beard),
                    variant = variant_hex(d.beard),
                    model = model,
                    kit = kit,
                } })
            end
        end
    elseif pick.kind == "style" and pick.style ~= nil then
        last_applied["hair"] = pick.style.hair
        table.insert(parts, { slot = "hair", entry = pick.style.hair })
        for _, x in pick.style.extras do
            table.insert(parts, x)
        end
    elseif pick.entry ~= nil and pick.slot ~= nil then
        last_applied[pick.slot] = pick.entry
        table.insert(parts, { slot = pick.slot, entry = pick.entry })
    end
    remember(ped, parts)
    log("guardado en " .. lead_name(current_lead(ped)) .. ": " .. pick.label)
    notify(if keep_on then "Puesto y guardado: " .. pick.label else "Puesto: " .. pick.label)
end

-- ---------------------------------------------------------------------------
-- Mantener el look: al abrir el juego, al cambiar de personaje o cuando el juego
-- lo viste de nuevo. Con un personaje recien aparecido mira 4 veces por segundo
-- (tambien en escenas), para que no se vea el pelo de fabrica; luego cada 3 s y, si el juego insiste en quitarlo, espera
-- cada vez mas (hasta 1 minuto) en vez de pelear con el.
-- Gafas, sombreros y ropa: al ponerlos o quitarlos, el juego viste al personaje
-- desde su ropa guardada, con el pelo de fabrica. Eso no es una pelea: se nota en
-- que cambio la ropa. Para que ese pelo no llegue a verse, el del personaje que se
-- maneja se mira en cada fotograma (step_watch) y se cambia en el mismo instante en
-- que el juego lo viste. step_keep queda de respaldo.
-- ---------------------------------------------------------------------------

local KEEP_EVERY = 3.0
local KEEP_WAITS = { 0, 3, 10, 30, 60 }
local FRESH_EVERY = 0.25
local FRESH_SECONDS = 15.0
local DRESS_EVERY = 0.5
local DRESS_MAX = 10 -- cambios de ropa seguidos que se atienden al momento
local DRESS_REFILL = 12 -- segundos para recuperar uno
local DRESS_WINDOW = 2.0 -- el juego puede vestir en varios pasos: segundos que dura un cambio
type Fix = { job: Job, look: string?, waited: number, ticks: number }
type Keep = {
    ped: string?, fresh: boolean, t: number, wait: number, tries: number, calm: number, age: number, seen: string,
    clothes: string?, dressed: boolean, quick: number, slow: number,
    on: boolean, at: number, worn: string?, window: number, fix: Fix?,
}
local function new_keep(ped: string?): Keep
    return {
        ped = ped, fresh = true, t = 0, wait = 0, tries = 0, calm = 0, age = 0, seen = "",
        clothes = nil, dressed = false, quick = DRESS_MAX, slow = 0,
        on = false, at = 0, worn = nil, window = 0, fix = nil,
    }
end
local keep_me = new_keep(nil)
local keep_mate = new_keep(nil)

-- El peinado guardado de los dos se pide al juego por adelantado: asi, al cargar
-- la partida o cambiar de personaje, ponerlo no tiene que esperar al disco.
local ready: { [string]: { key: string, request: string } } = {}
local ready_t = 0
local function step_ready(dt: number)
    ready_t -= dt
    if ready_t > 0 then
        return
    end
    ready_t = 2.0
    for _, lead in { "J", "L" } do
        local look = if keep_on then looks[lead] else nil
        local e = if look ~= nil then look.hair else nil
        local key = if e ~= nil and e.model ~= nil and e.kit ~= nil then e.model .. ":" .. e.kit else ""
        local r = ready[lead]
        if r ~= nil and r.key ~= key then
            drop_request(r.request)
            ready[lead] = nil
            r = nil
        end
        if r == nil and key ~= "" and e ~= nil then
            local req = call("VISE::_REQUEST_MODEL_OUTFIT", "u64,u32->h", e.model, e.kit)
            if type(req) == "string" and req ~= NONE16 then
                ready[lead] = { key = key, request = req }
            end
        end
    end
end

-- ---------------------------------------------------------------------------
-- Peinado permanente (encendido de fabrica; se apaga en el menu). El juego guarda de cada
-- personaje el cuerpo (con pelo, color y barba) y la ropa por separado, y los junta
-- cada vez que se pone un accesorio. Aqui se cambia SOLO el pelo, el color y la barba
-- del cuerpo guardado: asi el juego mismo lo viste con el peinado elegido. Eso queda
-- en la partida al guardar; lo que habia se apunta y se devuelve al apagar la opcion,
-- al restaurar el peinado original o al apagar "Mantener mi look siempre".
-- ---------------------------------------------------------------------------

local BODY_SLOT = 0x3DB5F65A
local RECORD_EVERY = 1.0
local RECORD_TRIES = 5
local CHARS = { J = 0x072B3FF4, L = 0xD058819F }
type Rec = { orig: { string }, added: { string } }
local permanent = vise.storage.get("permanent") ~= false
local records: { [string]: Rec } = {}
do
    local v = vise.storage.get("record")
    if type(v) == "table" then
        for lead in CHARS do
            local x = (v :: any)[lead]
            if type(x) == "table" and type(x.orig) == "table" and type(x.added) == "table" then
                records[lead] = { orig = x.orig, added = x.added }
            end
        end
    end
end
local record_t = 0
local record_fails: { [string]: number } = {}
local record_key: { [string]: string } = {}

local function record_read(lead: string): { string }?
    local h = call("PERSCHAR::_GET_HANDLE_OF_PERSCHAR_OUTFIT", "u32,u32->i32", CHARS[lead], BODY_SLOT)
    if type(h) ~= "number" or h == 0 or h == -1 then
        return nil
    end
    local list = pieces_of(h)
    return if #list >= 10 then list else nil -- con menos no es un cuerpo entero: no se toca
end

-- Escribe el cuerpo entero con las piezas nuevas. Si el juego no acepta alguna, no
-- escribe nada. Devuelve las piezas nuevas que quedaron, o nil.
local function record_write(lead: string, body: { string }, extra: { string }): { string }?
    local c = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
    if type(c) ~= "number" or c == -1 then
        return nil
    end
    local done: { string }? = nil
    local ok = true
    for _, list in { body, extra } do
        for _, p in list do
            if ok and call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", c, p) ~= true then
                log("cuerpo guardado: el juego no tiene cargada " .. p)
                ok = false
            end
        end
    end
    if ok then
        local was: { [string]: boolean } = {}
        for _, p in body do
            was[string.upper(p)] = true
        end
        local kept, added = 0, {} :: { string }
        for _, p in pieces_of(c) do
            if was[p] then
                kept += 1
            else
                table.insert(added, p)
            end
        end
        if kept == #body and (#extra == 0 or #added > 0)
            and call("MISC::_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT", "u32,i32,u32->b", CHARS[lead], c, BODY_SLOT) == true then
            done = added
        end
    end
    call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", c)
    return done
end

local function save_records()
    pcall(vise.storage.set, "record", records)
end

-- Las piezas de pelo del cuerpo guardado, por las listas del juego o por su etiqueta.
local function record_hair(body: { string }): { [string]: boolean }
    local out: { [string]: boolean } = {}
    for _, p in body do
        local it = item_hex(p)
        if HAIR_SET[it] and not BODY_SET[it] and not NOT_HAIR[it] then
            out[p] = true
        end
    end
    if next(out) ~= nil then
        return out
    end
    local found: string? = nil
    for _, p in body do
        local it = item_hex(p)
        if not BODY_SET[it] and not NOT_HAIR[it] and not COLOR_SET[it] and not BEARD_SET[it] and piece_has_tag(p, "hair") then
            if found ~= nil then
                return {} -- hay dudas: mejor no tocar nada
            end
            found = p
        end
    end
    if found ~= nil then
        out[found] = true
    end
    return out
end

local function has_all(list: { string }, on: { [string]: boolean }): boolean
    for _, p in list do
        if not on[string.upper(p)] then
            return false
        end
    end
    return true
end

local function look_key(look: SavedLook): string
    local out: { string } = {}
    for _, slot in { "hair", "color", "beard" } do
        local e = (look :: any)[slot]
        table.insert(out, if type(e) == "table" then e.item else tostring(e))
    end
    return table.concat(out, " ")
end

local function record_undo(lead: string, body: { string }): boolean
    local rec = records[lead]
    if rec == nil then
        return true
    end
    local ours: { [string]: boolean } = {}
    for _, p in rec.added do
        ours[string.upper(p)] = true
    end
    local rest: { string } = {}
    local found = false
    for _, p in body do
        if ours[p] then
            found = true
        else
            table.insert(rest, p)
        end
    end
    -- si lo nuestro ya no esta (otra partida, o paso por la barberia), no hay nada que devolver
    if found and record_write(lead, rest, rec.orig) == nil then
        return false
    end
    if found then
        log("cuerpo guardado de " .. lead_name(lead) .. ": devuelto el pelo original")
    end
    records[lead] = nil
    record_key[lead] = ""
    save_records()
    return true
end

local function record_put(lead: string, look: SavedLook, body: { string }): boolean
    local e = look.hair :: Entry
    local on: { [string]: boolean } = {}
    for _, p in body do
        on[p] = true
    end
    local rec = records[lead]
    local key = look_key(look)
    if rec ~= nil and record_key[lead] == key and has_all(rec.added, on) then
        return true
    end
    if e.model ~= nil and e.kit ~= nil then
        local r = ready[lead]
        if r == nil or call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", r.request) ~= true then
            return true -- aun cargando: no cuenta como fallo
        end
    end
    local hair = record_hair(body)
    if next(hair) == nil then
        log("cuerpo guardado de " .. lead_name(lead) .. ": no se reconoce su pelo, no se toca")
        return false
    end
    local ours: { [string]: boolean } = {}
    if rec ~= nil then
        for _, p in rec.added do
            ours[string.upper(p)] = true
        end
    end
    local rest: { string }, off = {}, {} :: { string }
    for _, p in body do
        local it = item_hex(p)
        if hair[p] or (look.color ~= nil and COLOR_SET[it]) or (look.beard ~= nil and BEARD_SET[it] and not BODY_SET[it]) or ours[p] then
            if not ours[p] then
                table.insert(off, p)
            end
        else
            table.insert(rest, p)
        end
    end
    local extra: { string } = { piece_str(e) }
    for _, p in e.also or {} do
        table.insert(extra, p)
    end
    if look.color ~= nil then
        table.insert(extra, piece_str(look.color))
    end
    if type(look.beard) == "table" then
        table.insert(extra, piece_str(look.beard))
    end
    local added = record_write(lead, rest, extra)
    if added == nil then
        return false
    end
    -- lo original: lo que habia antes de lo nuestro, pieza a pieza
    local orig = if rec ~= nil then table.clone(rec.orig) else {}
    if rec == nil or not has_all(rec.added, on) then
        orig = off
    else
        for _, p in off do
            table.insert(orig, p)
        end
    end
    records[lead] = { orig = orig, added = added }
    record_key[lead] = key
    save_records()
    log("cuerpo guardado de " .. lead_name(lead) .. ": " .. e.name .. " (" .. #body .. " -> " .. (#rest + #added) .. " piezas)")
    return true
end

local function step_record(dt: number)
    record_t -= dt
    if record_t > 0 then
        return
    end
    record_t = RECORD_EVERY
    if (not permanent and next(records) == nil)
        or call("VISE::_IS_MISSION_ACTIVE", "->b") == true
        or call("ANIMSCENE::_IS_CUTSCENE_PLAYING", "->b") == true
        or call("STREAMING::IS_PLAYER_SWITCH_IN_PROGRESS", "->b") == true then
        return
    end
    for lead in CHARS do
        local look = if permanent and keep_on then looks[lead] else nil
        local want = if look ~= nil and look.hair ~= nil then look_key(look) else "-"
        if record_fails[lead .. want] == nil then
            record_fails[lead .. want] = 0
        end
        if (want ~= "-" or records[lead] ~= nil) and record_fails[lead .. want] < RECORD_TRIES then
            local body = record_read(lead)
            if body ~= nil then
                local ok = if want ~= "-" then record_put(lead, look :: SavedLook, body) else record_undo(lead, body)
                record_fails[lead .. want] = if ok then 0 else record_fails[lead .. want] + 1
            end
        end
    end
end

local function drop_ready()
    for _, r in ready do
        drop_request(r.request)
    end
    table.clear(ready)
end

-- El otro protagonista, si esta en el mundo (al lado, en el carro o en una escena).
local PERSCHAR = { J = 0x072B3FF4, L = 0xD058819F }

local function mate_ped(me: string): string?
    local my = current_lead(me)
    local want = if my == "J" then "L" elseif my == "L" then "J" else nil
    if want == nil or not keep_on or looks[want] == nil then
        return nil
    end
    local function fits(h: any): boolean
        return type(h) == "string" and h ~= "" and h ~= NONE16 and h ~= me
            and call("ENTITY::DOES_ENTITY_EXIST", "h->b", h) == true and current_lead(h) == want
    end
    local h = call("PLAYER::_GET_PARTNER_PED", "->h")
    if fits(h) then
        return h
    end
    if call("PERSCHAR::_IS_PERSISTENT_CHARACTER_ENTITY_READY", "u32->b", PERSCHAR[want]) == true then
        local pc = call("PERSCHAR::_QUERY_PERSCHAR_INDEX_FROM_HASH", "u32->h", PERSCHAR[want])
        if type(pc) == "string" and pc ~= NONE16 then
            h = call("PERSCHAR::_GET_PERSCHAR_PED_INDEX", "h->h", pc)
            if fits(h) then
                return h
            end
        end
    end
    return nil
end

-- Todo lo que lleva puesto menos pelo, color y barba.
local function clothes_key(pieces: { string }): string
    local list: { string } = {}
    for _, p in pieces do
        local it = item_hex(p)
        if not HAIR_SET[it] and not COLOR_SET[it] and not BEARD_SET[it] then
            table.insert(list, it)
        end
    end
    table.sort(list)
    return table.concat(list, " ")
end

local function note_fix(ticks: number, waited: number, how: string)
    log(string.format("accesorio o ropa: peinado repuesto en %d fotogramas (%d ms) %s", ticks, math.floor(waited * 1000), how))
end

local function drop_fix(k: Keep)
    if k.fix ~= nil then
        release_job(k.fix.job)
        k.fix = nil
    end
end

-- Pone la ropa ya preparada en cuanto el juego la tiene (casi siempre al momento).
local function push_fix(ped: string, k: Keep, f: Fix)
    f.look = f.look or call("MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION", "i32->h", f.job.coll)
    if f.look ~= nil and call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", f.look) == true then
        call("INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED", "h,h,b->b", ped, f.look, false)
        drop_fix(k)
        note_fix(f.ticks, f.waited, "ok")
    elseif f.waited > 1.5 then
        drop_fix(k)
        k.on = false -- que siga el respaldo
        note_fix(f.ticks, f.waited, "tarde")
    end
end

-- true mientras esta cambiando el pelo.
local function step_watch(dt: number, ped: string, k: Keep): boolean
    if ped ~= k.ped then
        drop_fix(k)
        return false
    end
    k.window -= dt
    local f = k.fix
    if f ~= nil then
        f.waited += dt
        f.ticks += 1
        push_fix(ped, k, f)
        return true
    end
    local look = if keep_on then looks[current_lead(ped)] else nil
    local e = if look ~= nil then look.hair else nil
    if look == nil or e == nil then
        k.on = false
        return false
    end
    -- lo normal: el pelo sigue en su sitio, y con mirar una pieza basta
    local c = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
    if type(c) ~= "number" then
        return false
    end
    local pieces: { string }? = nil
    if call("MISC::_COPY_PED_OUTFIT_TO_COLLECTION", "h,i32->b", ped, c) == true then
        local want = if e.real ~= nil and e.real[1] ~= nil then e.real[1] else e.item
        local p = call("VISE::_GET_OUTFIT_COLLECTION_ITEM", "i32,i32->u64", c, k.at)
        if not (k.on and type(p) == "string" and item_hex(p) == want) then
            pieces = pieces_of(c)
        end
    end
    call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", c)
    if pieces == nil or #pieces == 0 then
        return false
    end
    local on: { [string]: boolean } = {}
    for i, p in pieces do
        local it = item_hex(p)
        on[it] = true
        if it == e.item or (e.real ~= nil and it == e.real[1]) then
            k.at = i - 1
        end
    end
    if wears(e, on) then
        k.on, k.worn = true, clothes_key(pieces)
        return false
    end
    if not k.on then
        return false -- aun no se ha puesto: es cosa de step_keep
    end
    if clothes_key(pieces) ~= k.worn then
        k.window = DRESS_WINDOW
    end
    if k.window <= 0 or k.quick < 1 or call("STREAMING::IS_PLAYER_SWITCH_IN_PROGRESS", "->b") == true then
        k.on = false -- solo cambio el pelo (barberia, otro mod): con calma, step_keep
        return false
    end
    k.quick -= 1
    local hair, how = hair_of(ped, pieces)
    if how ~= "conocido" and #hair == 1 then
        HAIR_SET[item_hex(hair[1])] = true
    end
    local extras: { { slot: string, entry: Entry } } = {}
    for _, slot in { "color", "beard" } do
        local x = (look :: any)[slot]
        if type(x) == "table" then
            table.insert(extras, { slot = slot, entry = x })
        end
    end
    local j: Job = {
        slot = "hair", entry = e, extras = if #extras > 0 then extras else nil, restore_pieces = nil,
        step = "build", waited = 0, label = e.name, silent = true, on_done = nil, shave = look.beard == false,
    }
    if not build_look(j, ped) then
        release_job(j)
        k.on = false
        note_fix(0, 0, "no")
        return false
    end
    local fix: Fix = { job = j, look = nil, waited = 0, ticks = 0 }
    k.fix = fix
    push_fix(ped, k, fix)
    return true
end

local function step_keep(dt: number, ped: string, k: Keep)
    local mate = k == keep_mate
    if ped ~= k.ped then
        -- personaje nuevo (o partida recien cargada)
        local n = new_keep(ped)
        if mate then
            keep_mate = n
        else
            keep_me = n
        end
        return
    end
    k.t += dt
    k.wait -= dt
    k.calm += dt
    k.age += dt
    k.slow += dt
    k.quick = math.min(DRESS_MAX, k.quick + dt / DRESS_REFILL)
    local new = k.age < FRESH_SECONDS
    if k.t < (if new then FRESH_EVERY else DRESS_EVERY) then
        return
    end
    k.t = 0
    local lead = current_lead(ped)
    if k.fresh and k.age >= KEEP_EVERY then
        k.fresh = false
        if repair(ped) then
            if job ~= nil and mate then
                job.mate = ped
            end
            return
        end
    end
    local look = if keep_on then looks[lead] else nil
    if look == nil or call("STREAMING::IS_PLAYER_SWITCH_IN_PROGRESS", "->b") == true then
        return
    end
    local pieces = read_ped_pieces(ped)
    if pieces == nil then
        return
    end
    if new then
        -- a medio vestir no se toca: dos lecturas seguidas iguales
        local seen = table.concat(pieces, " ")
        if #pieces == 0 or seen ~= k.seen then
            k.seen = seen
            return
        end
    end
    local clothes = clothes_key(pieces)
    if clothes ~= k.clothes then
        local first = k.clothes == nil
        k.clothes = clothes
        if not first then
            -- se acaba de poner o quitar algo: se mira otra vez en un momento, ya vestido
            k.dressed = true
            k.t = DRESS_EVERY - FRESH_EVERY
            return
        end
    end
    local at_once = k.dressed and k.quick >= 1
    if not at_once and (k.wait > 0 or (not new and k.slow < KEEP_EVERY)) then
        return
    end
    k.slow = 0
    local on: { [string]: boolean } = {}
    local bearded = false
    for _, p in pieces do
        local it = item_hex(p)
        on[it] = true
        bearded = bearded or BEARD_SET[it] == true
    end
    local missing: { { slot: string, entry: Entry } } = {}
    for _, slot in { "hair", "color", "beard" } do
        local e = (look :: any)[slot]
        if type(e) == "table" and not wears(e, on) then
            table.insert(missing, { slot = slot, entry = e })
        end
    end
    local shave = look.beard == false and bearded
    if #missing == 0 and not shave then
        k.dressed = false
        if k.calm > 120 then
            k.tries = 0
        end
        return
    end
    if at_once then
        k.quick -= 1
        k.tries = 0
        log("cambio de ropa o accesorio en " .. lead_name(lead) .. ": se repone el peinado")
    end
    k.dressed = false
    k.tries = math.min(k.tries + 1, #KEEP_WAITS)
    k.wait, k.calm = KEEP_WAITS[k.tries], 0
    -- lo que lleva ahora se aprende, para que lo nuevo lo reemplace
    do
        local hair, how = hair_of(ped, pieces)
        if how ~= "conocido" and #hair == 1 then
            HAIR_SET[item_hex(hair[1])] = true
        end
    end
    if #missing == 0 then
        start_apply("beard", nil, "afeitado", true, nil)
        if job ~= nil and mate then
            job.mate = ped
        end
        return
    end
    local first = table.remove(missing, 1) :: any
    local extras: { { slot: string, entry: Entry } } = {}
    for _, x in missing do
        -- lo de otro NPC necesita su propia carga: va en la siguiente vuelta
        if x.entry.model == nil or (x.entry.model == first.entry.model and x.entry.kit == first.entry.kit) then
            table.insert(extras, x)
        end
    end
    log("volviendo a poner en " .. lead_name(lead) .. ": " .. first.entry.name)
    start_apply(first.slot, first.entry, first.entry.name, true, function(status: string)
        if status == "ok" and mate then
            keep_look(ped)
        elseif status == "ok" then
            local p = current_ped()
            if p ~= nil then
                keep_shown()
                keep_look(p)
            end
        end
    end)
    if job ~= nil then
        job.mate = if mate then ped else nil
        if #extras > 0 then
            job.extras = extras
        end
    end
end

local mate_t = 0
local function step_mate(dt: number, me: string)
    mate_t += dt
    if mate_t < FRESH_EVERY then
        return
    end
    local h = mate_ped(me)
    if h ~= nil then
        step_keep(mate_t, h, keep_mate)
    end
    mate_t = 0
end

local function restore_kept(ped: string)
    local all = base[current_lead(ped)]
    shown, shown_ok = nil, false
    if all == nil then
        return
    end
    if job ~= nil then
        release_job(job)
    end
    job = {
        slot = "restore", entry = nil, restore_pieces = nil, full = all, step = "build", waited = 0,
        label = "tu peinado", silent = true, preview = true, on_done = nil,
    }
end

-- Pone lo elegido; al terminar bien y si es para quedarse, lo confirma.
local function wear(ped: string, pick: Pick, preview: boolean, fresh: boolean?)
    if npc_job ~= nil then
        end_npc(false, nil)
    end
    fail_restore = false
    shown, shown_ok = pick, false
    local function done(ok: boolean)
        if shown ~= pick then
            return
        end
        shown_ok = ok
        if not ok then
            -- nada a medias: vuelve a quedar como estaba
            local p = current_ped()
            if p ~= nil and base[current_lead(p)] ~= nil then
                fail_restore = true
            end
        end
        if ok and not preview then
            local p = current_ped()
            if p ~= nil then
                commit(p, pick)
            end
        end
    end
    if pick.kind == "npc" and pick.npc ~= nil then
        start_npc(pick.npc, pick.label, preview, fresh == true, done)
        return
    end
    local entry = if pick.style ~= nil then pick.style.hair else pick.entry
    local slot = if pick.style ~= nil then "hair" else (pick.slot or "hair")
    start_apply(slot, entry, pick.label, true, function(status: string)
        local me = current_ped()
        if status == "ok" and slot == "hair" and entry ~= nil and entry.model == nil and not SHOP_HAIR[entry.item] and me ~= nil then
            -- los que no son de barberia: se comprueba que de verdad sea pelo
            local on = read_ped_pieces(me)
            local group = if on ~= nil then group_of(me, on) else {}
            local brows = if on ~= nil then with_tags(me, on, BROW_TAGS) else {}
            local found = #group == 0
            for _, p in group do
                if item_hex(p) == entry.item or (entry.real ~= nil and table.find(entry.real, item_hex(p)) ~= nil) then
                    found = brows[p] == nil
                end
            end
            if not found then
                log("no es pelo, fuera de la lista: " .. pick.label)
                done(false)
                hide(entry.item)
                return
            end
        end
        if status ~= "ok" and shown == pick then
            notify("No le sirve a " .. lead_name(current_lead(ped)) .. ": " .. pick.label, 2.2)
        end
        done(status == "ok")
    end)
    if job ~= nil then
        job.preview = preview
        job.from_base = true
        job.extras = if pick.style ~= nil then pick.style.extras else nil
    end
end

local function accept(pick: Pick)
    local ped = current_ped()
    if ped == nil then
        return
    end
    selftest = nil
    if shown == pick and shown_ok then
        commit(ped, pick)
    else
        hover, hover_t = pick, 0
        wear(ped, pick, false)
    end
end

local function step_preview(dt: number, ped: string, open: boolean)
    local want: Pick? = nil
    if open and live and active_menu ~= nil then
        local row = active_menu.rows[active_menu.selected]
        want = if row ~= nil then row.pick else nil
    end
    if want ~= hover then
        hover, hover_t = want, 0
    else
        hover_t += dt
    end
    if fail_restore and job == nil and npc_job == nil then
        fail_restore = false
        local keep = shown
        restore_kept(ped)
        shown = keep -- no se intenta otra vez hasta pasar a otro
        return
    end
    -- algo elegido con Enter se deja terminar
    if (job ~= nil and not job.preview) or (npc_job ~= nil and not npc_job.preview) then
        return
    end
    if want == shown then
        return
    end
    if want == nil then
        if hover_t >= 0.12 or not open then
            if npc_job ~= nil then
                end_npc(false, nil)
            end
            restore_kept(ped)
        end
        return
    end
    if hover_t >= (if want.kind == "npc" and npc_cache[want.npc :: string] == nil then PREVIEW_WAIT_NPC else PREVIEW_WAIT) then
        wear(ped, want, true)
    end
end

-- ---------------------------------------------------------------------------
-- Copiar peinado del NPC más cercano (solo bajo clic explícito del usuario)
-- ---------------------------------------------------------------------------

local function copy_nearest_npc_hair(ped: string)
    selftest = nil
    local okp, px, py, pz = pcall(vise.native.call, "ENTITY::GET_ENTITY_COORDS", "h,b->v3", ped, true)
    if not okp or type(px) ~= "number" or type(py) ~= "number" or type(pz) ~= "number" then
        notify("No se pudo leer tu posición.")
        return
    end

    local out = buffer.create(16)
    local found_npc: string? = nil
    local okf, found = pcall(
        vise.native.call,
        "PED::GET_CLOSEST_PED",
        "v3,f32,b,b,buf,b,b,b,b->b",
        px, py, pz, 12.0,
        true, false, out, false, false, true, false
    )
    if okf and found == true then
        local h = buffer.readstring(out, 0, 16)
        if h ~= NONE16 and h ~= ped then
            found_npc = h
        end
    end

    if found_npc == nil then
        notify("Acércate más a un NPC (menos de 12 m) e inténtalo de nuevo.")
        return
    end

    if fits_lead(found_npc, ped) == false then
        notify(if current_lead(ped) == "J" then "La persona mas cercana es mujer: ese peinado es para Lucia." else "La persona mas cercana es hombre: ese peinado es para Jason.")
        return
    end

    local pieces = read_ped_pieces(found_npc)
    if pieces == nil then
        notify("Ese NPC no expone piezas de peinado.")
        return
    end

    local hair, how = hair_of(found_npc, pieces, true)
    log("NPC cercano: " .. how)
    if #hair == 0 then
        notify("A ese NPC no se le puede copiar el peinado (puede ir calvo o con gorra).")
        log("NPC cercano sin pelo reconocible (" .. tostring(#pieces) .. " piezas)")
        return
    end
    local model = call("ENTITY::GET_ENTITY_MODEL", "h->u64", found_npc)
    local outfit = call("PED::_GET_EQUIPPED_OUTFIT_FOR_PED", "h->i32", found_npc)
    if type(outfit) == "number" and outfit < 0 then
        outfit += 4294967296
    end
    local has_kit = type(model) == "string" and type(outfit) == "number" and outfit ~= 0
    local it = item_hex(hair[1])
    log(string.format("NPC cercano: pelo %s (%s)", hair[1], how))
    accept({ kind = "entry", slot = "hair", label = "NPC cercano (" .. string.sub(it, 1, 4) .. ")", entry = {
        name = "NPC cercano (" .. string.sub(it, 1, 4) .. ")",
        item = it,
        variant = variant_hex(hair[1]),
        model = if has_kit then model else nil,
        kit = if has_kit then outfit else nil,
        also = if #hair > 1 then { table.unpack(hair, 2) } else nil,
    } })
end

-- ---------------------------------------------------------------------------
-- Menú propio con ui_kit (carga perezosa; filtrado por personaje actual)
-- ---------------------------------------------------------------------------

local demente_main: any = nil
local demente_favs: any = nil
local built_for_lead: string = ""

local HAIR_HINTS = { { "alt", "Girar" } }
local LIST_HINTS = { { "alt", "Girar" }, { "extra", "Eliminar" } }

-- Con que nombre se recuerda algo eliminado de las listas.
local function pick_key(pick: Pick): string?
    if pick.kind == "npc" then
        return pick.npc
    elseif pick.kind == "entry" and pick.entry ~= nil then
        return pick.entry.item
    end
    return nil
end

drop_row = function(key: string)
    local m = active_menu
    if m == nil then
        return
    end
    for i, row in m.rows do
        if row.pick ~= nil and pick_key(row.pick) == key then
            table.remove(m.rows, i)
            m:select(math.max(1, math.min(m.selected, #m.rows)))
            return
        end
    end
end

local function pick_row(pick: Pick): any
    return W.action(pick.label, function()
        accept(pick)
    end, { pick = pick })
end

local function set_view(i: number)
    cam_view = i
    pcall(vise.storage.set, "cam_view", i)
end

-- En Favoritos, "Eliminar" quita el favorito y nada mas: el peinado sigue en las listas.
local demente_fav_rows: () -> { any }
local function drop_favorite(menu: any, fav: SavedFav)
    local i = table.find(favorites, fav)
    if i == nil then
        return
    end
    table.remove(favorites, i)
    save_favorites()
    local at = menu.selected
    menu:set_rows(demente_fav_rows())
    menu:select(math.max(1, math.min(at, #menu.rows)))
    notify("Quitado de Favoritos: " .. fav.name, 2.0)
end

local function on_menu_key(menu: any, action: string, row: any)
    if action == "alt" then
        set_view(cam_view % #CAM_VIEWS + 1)
    elseif action == "extra" and row ~= nil and row.pick ~= nil and row.pick.fav ~= nil then
        drop_favorite(menu, row.pick.fav)
    elseif action == "extra" and row ~= nil and row.pick ~= nil then
        local key = pick_key(row.pick)
        if key ~= nil then
            notify("Eliminado de la lista: " .. row.pick.label, 2.0)
            hide(key, true)
        end
    end
end

-- Un menu sin desenfoque, para que se vea el personaje al lado.
local function hair_menu(title: string, rows: { any }, npc: boolean?): any
    local hints: { { string } } = {}
    for _, h in (if npc then LIST_HINTS else HAIR_HINTS) do
        table.insert(hints, { h[1], T(h[2]) })
    end
    return UI.menu(T(title), rows, {
        blur = false,
        hints = hints,
        on_key = on_menu_key,
        on_open = function(m: any)
            active_menu = m
        end,
    })
end

local function demente_entry_row(slot: string, entry: Entry): any
    return pick_row({ kind = "entry", slot = slot, entry = entry, label = entry.name })
end

local function nice_name(n: string): string
    local words: { string } = {}
    for w in string.gmatch(n, "[^_]+") do
        table.insert(words, w)
    end
    if words[1] == "cs" then
        table.remove(words, 1)
    end
    local out: { string } = {}
    for i, w in words do
        local skip = (i <= 4 and (#w == 1 or w == "aa" or w == "ci" or w == "ie" or w == "cmp" or w == "csc"))
            or w == "f" or w == "m" or w == "x" or w == "mixed" or w == "mid" or w == "00"
        if not skip then
            table.insert(out, string.upper(string.sub(w, 1, 1)) .. string.sub(w, 2))
        end
    end
    return if #out > 0 then table.concat(out, " ") else n
end

local NPC_PAGE = 40

-- Las filas se crean al abrir cada pagina: son mas de dos mil personas.
local function npc_group(title: string, keys: { string }, sex: string): (any, number)
    local names: { string } = {}
    for _, key in keys do
        local text = if okn and type(NPCS) == "table" then NPCS[key] else nil
        if type(text) == "string" then
            for n in string.gmatch(text, "%S+") do
                if not hidden[n] and (learned[n] == nil or learned[n] == sex) then
                    table.insert(names, n)
                end
            end
        end
    end
    local pages: { any } = {}
    for from = 1, #names, NPC_PAGE do
        local to = math.min(#names, from + NPC_PAGE - 1)
        local m: any = hair_menu(title, {}, true)
        m.on_open = function(me: any)
            if #me.rows == 0 then
                local rows: { any } = {}
                for i = from, to do
                    table.insert(rows, pick_row({ kind = "npc", npc = names[i], label = nice_name(names[i]) }))
                end
                me:set_rows(rows)
            end
            active_menu = me
        end
        table.insert(pages, W.submenu(nice_name(names[from]) .. "  -  " .. nice_name(names[to]), m))
    end
    return hair_menu(title, pages), #names
end

local function demente_list_rows(list: { Entry }, slot: string): { any }
    local rows: { any } = {}
    for _, entry in list do
        if not hidden[entry.item] then
            table.insert(rows, demente_entry_row(slot, entry))
        end
    end
    return rows
end

demente_fav_rows = function(): { any }
    local rows: { any } = {}
    table.insert(rows, W.action("+ Guardar último peinado aplicado", function()
        local cur = last_applied["hair"]
        if cur == nil then
            notify("Primero aplica un peinado para guardarlo.")
            return
        end
        for _, f in favorites do
            if f.item == cur.item and f.variant == cur.variant then
                notify("Ya está en Favoritos: " .. cur.name)
                return
            end
        end
        table.insert(favorites, {
            name = cur.name,
            slot = "hair",
            item = cur.item,
            variant = cur.variant,
            model = cur.model,
            kit = cur.kit,
            also = cur.also,
            real = cur.real,
        })
        save_favorites()
        notify("Guardado en Favoritos: " .. cur.name)
        if demente_favs ~= nil then
            demente_favs:set_rows(demente_fav_rows())
        end
    end))
    for _, fav in favorites do
        table.insert(rows, pick_row({ kind = "entry", slot = fav.slot, label = fav.name, fav = fav, entry = {
            name = fav.name,
            item = fav.item,
            variant = fav.variant,
            model = fav.model,
            kit = fav.kit,
            also = fav.also,
            real = fav.real,
        } }))
    end
    if #favorites == 0 then
        table.insert(rows, W.info("Todavía no hay favoritos"))
    end
    return rows
end

local function demente_build_menus(lead: string)
    built_for_lead = lead
    local is_lucia = (lead == "L")
    local own_list = if is_lucia then LUCIA_HAIRS else JASON_HAIRS
    local own_title = if is_lucia then "Peinados de Lucia" else "Peinados de Jason"
    local npc_list = if is_lucia then NPC_HAIRS_F else NPC_HAIRS_M

    local own_menu = hair_menu(own_title, demente_list_rows(own_list, "hair"), true)

    local npc_rows: { any } = {}
    table.insert(npc_rows, W.action("Copiar peinado del NPC cercano", function()
        local cur_ped = current_ped()
        if cur_ped ~= nil then
            copy_nearest_npc_hair(cur_ped)
        end
    end))
    for _, entry in npc_list do
        if not hidden[entry.item] then
            table.insert(npc_rows, demente_entry_row("hair", entry))
        end
    end
    local sex = if is_lucia then "f" else "m"
    local npc_total = 0
    local groups: { any } = {
        { "Personajes de la historia", { "story_" .. sex } },
        { "Otros personajes", { "story_x" } },
        { "Calle", { "street_" .. sex } },
        { "Trabajadores", { "work_" .. sex } },
        { "Policia", { "law_" .. sex } },
        { "Pandillas", { "gang_" .. sex } },
        { "Misiones", { "other_" .. sex } },
    }
    for i, g in groups do
        local m, n = npc_group(g[1], g[2], sex)
        npc_total += n
        table.insert(npc_rows, 1 + i, W.submenu(string.format("%s  %d", g[1], n), m))
    end
    if not is_lucia then
        table.insert(npc_rows, 1, W.toggle("Copiar tambien la barba", copy_beard, function(on: boolean)
            copy_beard = on
            pcall(vise.storage.set, "copy_beard", on)
        end))
    end
    local npc_menu = hair_menu(if is_lucia then "Mujeres NPC" else "Hombres NPC", npc_rows)

    local colors_menu = hair_menu("Colores de Pelo", demente_list_rows(HAIR_COLORS, "color"), true)

    local beard_rows: { any } = {}
    table.insert(beard_rows, W.action("Sin Barba (Afeitado)", function()
        selftest = nil
        start_apply("beard", nil, "Sin Barba (Afeitado)", false, function()
            local p = current_ped()
            if p ~= nil then
                commit(p, nil)
                local lead = current_lead(p)
                local look = looks[lead] or {}
                look.beard = false
                looks[lead] = look
                save_looks()
            end
        end)
    end))
    for _, entry in SHOP_BEARDS do
        if not hidden[entry.item] then
            table.insert(beard_rows, demente_entry_row("beard", entry))
        end
    end
    for _, entry in BEARDS do
        if not hidden[entry.item] then
            table.insert(beard_rows, demente_entry_row("beard", entry))
        end
    end
    local beards_menu = hair_menu("Barbas / Vello Facial", beard_rows)

    demente_favs = hair_menu("Favoritos", demente_fav_rows(), true)

    local style_rows: { any } = {}
    for _, st in (if is_lucia then STYLES_L else STYLES_J) do
        table.insert(style_rows, pick_row({ kind = "style", style = st, label = st.name }))
    end
    if not is_lucia then
        table.insert(style_rows, 1, pick_row({ kind = "npc", npc = "cs_raul", label = "Raul (su pelo y su barba)" }))
    end
    local styles_menu = hair_menu("Estilos completos", style_rows)
    local pick_list = if is_lucia then LUCIA_BANGS else JASON_LONG
    local pick_title = if is_lucia then "Con flequillo" else "Largos"
    local pick_menu = hair_menu(pick_title, demente_list_rows(pick_list, "hair"), true)

    local main_rows: { any } = {
        W.submenu(string.format("Estilos completos (%d)", #style_rows), styles_menu),
        W.submenu(string.format("%s (%d)", pick_title, #pick_list), pick_menu),
        W.submenu(string.format("%s (%d)", own_title, #own_list), own_menu),
        W.submenu(string.format(if is_lucia then "Peinados de mujeres NPC (%d)" else "Peinados de hombres NPC (%d)", npc_total), npc_menu),
        W.submenu(string.format("Colores de Pelo (%d)", #HAIR_COLORS), colors_menu),
    }
    if not is_lucia then
        table.insert(main_rows, W.submenu(string.format("Barbas / Vello Facial (%d)", #BEARDS + #SHOP_BEARDS), beards_menu))
    end
    table.insert(main_rows, W.submenu("Favoritos", demente_favs))
    table.insert(main_rows, W.toggle("Mantener mi look siempre", keep_on, function(on: boolean)
        keep_on = on
        pcall(vise.storage.set, "keep_look", on)
    end))
    table.insert(main_rows, W.toggle("Peinado permanente", permanent, function(on: boolean)
        permanent = on
        pcall(vise.storage.set, "permanent", on)
        table.clear(record_fails)
        record_t = 0
        if on then
            notify("El peinado se queda con cualquier accesorio y se guarda en tu partida.", 5.0)
        else
            notify("Vuelve el pelo original a tu partida. Guarda la partida antes de quitar el mod.", 6.0)
        end
    end))
    table.insert(main_rows, W.toggle("Vista previa en vivo", live, function(on: boolean)
        live = on
        pcall(vise.storage.set, "live_preview", on)
    end))
    table.insert(main_rows, W.choice("Camara", CAM_VIEWS, cam_view, function(_t: string, i: number)
        set_view(i)
    end))
    table.insert(main_rows, W.choice("Language / Idioma", { "English", "Español" }, if lang == "es" then 2 else 1, function(_t: string, i: number)
        lang = if i == 2 then "es" else "en"
        pcall(vise.storage.set, "lang", lang)
        UI.close_all()
        built_for_lead = ""
        pending_open = true
    end))
    table.insert(main_rows, W.action("Probar todos los peinados (Auto-test)", function()
        local cur_ped = current_ped()
        if cur_ped ~= nil then
            if selftest ~= nil then
                selftest = nil
                notify("Auto-test cancelado.")
            else
                start_selftest(cur_ped)
            end
        end
    end))
    table.insert(main_rows, W.action("Arreglar cejas", function()
        local p = current_ped()
        if p ~= nil and job == nil then
            keep_look(p)
            notify(if repair(p) then "Cejas y pestanas devueltas." else "No le falta nada.")
        end
    end))
    table.insert(main_rows, W.action("Devolver los eliminados", function()
        local n = count_by_hand()
        if n > 0 then
            bring_back()
            UI.close_all()
            built_for_lead = "" -- las listas se rehacen con ellos dentro
            pending_open = true
        end
        notify(string.format("Peinados devueltos a las listas: %d", n))
    end))
    table.insert(main_rows, W.action("Restaurar Peinado Original", function()
        local cur_ped = current_ped()
        if cur_ped ~= nil then
            start_restore(cur_ped)
        end
    end))
    table.insert(main_rows, W.action("Cerrar", function()
        UI.close_all()
    end))

    demente_main = hair_menu("Portable Barber (" .. lead_name(lead) .. ")", main_rows)
end

local function demente_menu_open(): boolean
    return active_menu ~= nil and UI.is_open(active_menu)
end

local function demente_open_menu(ped: string)
    local lead = current_lead(ped)
    if demente_main == nil or built_for_lead ~= lead then
        demente_build_menus(lead)
    end
    if demente_favs ~= nil then
        demente_favs:set_rows(demente_fav_rows())
    end
    if shown == nil and job == nil and npc_job == nil then
        keep_look(ped)
        repair(ped)
    end
    UI.focus(demente_main)
    log("menú de peinados abierto (ui_kit, " .. lead_name(lead) .. ")")
end

local function demente_close_menu()
    UI.close_all()
    log("menú de peinados cerrado")
end

-- ---------------------------------------------------------------------------
-- Integración limpia con VISE Menu (Insert -> Extensions & Custom Menus)
-- ---------------------------------------------------------------------------

local bridge = MenuBridge.new()
local page = bridge:add_menu(
    "demente_peinados_nativo",
    "Portable Barber Unlocked",
    T("Cambia peinados (Jason, Lucia, NPCs), color de pelo y barba sin lag.")
)
page:add_action("open_menu", T("Abrir Menú de Peinados (F11)"), T("Abre la lista interactiva de peinados"), function()
    pending_open = true
end)
page:add_action("copy_npc", T("Copiar Peinado de NPC Cercano"), T("Copia el peinado del NPC más cercano"), function()
    local cur_ped = current_ped()
    if cur_ped ~= nil then
        copy_nearest_npc_hair(cur_ped)
    end
end)
page:add_action("restore_orig", T("Restaurar Peinado Original"), T("Vuelve al peinado original del personaje"), function()
    local cur_ped = current_ped()
    if cur_ped ~= nil then
        start_restore(cur_ped)
    end
end)
bridge:sync(true)

-- ---------------------------------------------------------------------------
-- Loop principal ultraligero (cero escaneos en segundo plano)
-- ---------------------------------------------------------------------------

vise.on_tick(function(dt: number)
    pcall(UI.tick, dt)
    bridge:poll()

    local ped = current_ped()
    if ped ~= nil then
        local open = demente_menu_open()
        if open and (call("ANIMSCENE::_IS_CUTSCENE_PLAYING", "->b") == true
            or call("STREAMING::IS_PLAYER_SWITCH_IN_PROGRESS", "->b") == true) then
            UI.close_all()
            open = false
        end
        if #npc_orphans > 0 then
            step_orphans(dt)
        end
        if npc_job ~= nil then
            step_npc(dt, ped)
        end
        step_ready(dt)
        if job ~= nil then
            local who = job.mate
            if who ~= nil and call("ENTITY::DOES_ENTITY_EXIST", "h->b", who) ~= true then
                release_job(job) -- el acompanante se fue a mitad
                job = nil
            else
                step_job(dt, who or ped)
            end
        elseif selftest ~= nil then
            shown, shown_ok = selftest, false -- al terminar se vuelve al look confirmado
            step_selftest(dt, ped)
        end
        if selftest == nil and (open or shown ~= nil or npc_job ~= nil) then
            step_preview(dt, ped, open)
        end
        if open or cam ~= nil then
            step_cam(ped, open)
        end
        if not open and job == nil and npc_job == nil and selftest == nil and shown == nil then
            if not step_watch(dt, ped, keep_me) then
                step_keep(dt, ped, keep_me)
            end
            if job == nil then
                step_mate(dt, ped)
                step_record(dt)
            end
        else
            drop_fix(keep_me)
        end
    end

    local key_hit = vise.input.just_pressed(OPEN_KEY)
    local pad_hit = vise.input.pad_is_down(OPEN_PAD_HOLD) and vise.input.pad_just_pressed(OPEN_PAD_PRESS)

    if pending_open or key_hit or pad_hit then
        pending_open = false
        if demente_menu_open() then
            demente_close_menu()
        elseif ped ~= nil then
            demente_open_menu(ped)
        end
    end
end)

vise.on_unload(function(reason: string)
    if reason == "shutdown" then
        return
    end
    stop_cam()
    drop_fix(keep_me)
    drop_ready()
    if npc_job ~= nil and npc_job.ped ~= nil then
        delete_ped(npc_job.ped)
    end
    if job ~= nil then
        release_job(job)
    end
end)

log(string.format(
    "listo v2.1 (Jason=%d, Lucia=%d, NPC_M=%d, NPC_F=%d, Colores=%d, Barbas=%d) | Tecla: F11 o RB+Izquierda",
    #JASON_HAIRS, #LUCIA_HAIRS, #NPC_HAIRS_M, #NPC_HAIRS_F, #HAIR_COLORS, #BEARDS
))
