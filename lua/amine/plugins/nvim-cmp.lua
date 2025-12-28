return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/cmp-buffer", -- source for text in buffer
    "hrsh7th/cmp-path", -- source for file system paths
    {
      "L3MON4D3/LuaSnip",
      -- follow latest release.
      version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
      -- install jsregexp (optional!).
      build = "make install_jsregexp",
    },
    "saadparwaiz1/cmp_luasnip", -- for autocompletion
    "rafamadriz/friendly-snippets", -- useful snippets
    "onsails/lspkind.nvim", -- vs-code like pictograms
  },
  config = function()
    local cmp = require("cmp")

    local luasnip = require("luasnip")

    local lspkind = require("lspkind")
    -- snippets:
    local s = luasnip.snippet
    local t = luasnip.text_node
    local i = luasnip.insert_node
    local f = luasnip.function_node

    local pascal_filename = function()
      local name = vim.fn.expand("%:t:r")
      return name:sub(1, 1):upper() .. name:sub(2)
    end

    local filename = function()
      return vim.fn.expand("%:t:r")
    end

    luasnip.add_snippets("typescript", {
      s("nget", {
        t({
          'import { NextRequest, NextResponse } from "next/server";',
          "",
          "export async function GET(request: NextRequest) {",
          "  try {",
          '    return NextResponse.json("done", { status: 200 });',
          "  } catch {",
          '    return NextResponse.json("something went wrong", { status: 500 });',
          "  }",
          "}",
        }),
      }),
      s("npost", {
        t({
          'import { NextRequest, NextResponse } from "next/server";',
          "",
          "export async function POST(request: NextRequest) {",
          "  const {} = await request.json()",
          "  try {",
          '    return NextResponse.json("done", { status: 200 });',
          "  } catch {",
          '    return NextResponse.json("something went wrong", { status: 500 });',
          "  }",
          "}",
        }),
      }),
      s("npatch", {
        t({
          'import { NextRequest, NextResponse } from "next/server";',
          "",
          "export async function PATCH(request: NextRequest) {", -- Changed to PATCH
          "  const {} = await request.json()",
          "  try {",
          '    return NextResponse.json("done", { status: 200 });',
          "  } catch {",
          '    return NextResponse.json("something went wrong", { status: 500 });',
          "  }",
          "}",
        }),
      }),
      s("ndelete", {
        t({
          'import { NextRequest, NextResponse } from "next/server";',
          "",
          "export async function DELETE(request: NextRequest) {", -- Changed to DELETE
          "  const {} = await request.json()",
          "  try {",
          '    return NextResponse.json("done", { status: 200 });',
          "  } catch {",
          '    return NextResponse.json("something went wrong", { status: 500 });',
          "  }",
          "}",
        }),
      }),
    })

    -- tsx

    luasnip.add_snippets("typescriptreact", {

      -- React Native Component (View + Text)
      s("rnb", {
        t('import React from "react";'),
        t({ "", 'import { View, Text } from "react-native";', "", "" }),
        t("const "),
        f(pascal_filename, {}),
        t(": React.FC = () => {"),
        t({ "", "  return (" }),
        t({ "", "    <View>" }),
        t({ "", "      <Text>" }),
        i(0, "Hello, React Native!"),
        t({ "</Text>" }),
        t({ "", "    </View>" }),
        t({ "", "  );" }),
        t({ "", "};", "", "" }),
        t("export default "),
        f(pascal_filename, {}),
        t(";"),
      }),

      -- React Native useState Hook
      s("us", {
        t("const ["),
        i(1, "state"),
        t(", set"),
        f(function(args)
          return args[1][1]:sub(1, 1):upper() .. args[1][1]:sub(2)
        end, { 1 }),
        t("] = React.useState("),
        i(0, "initialValue"),
        t(");"),
      }),

      -- React Native useEffect Hook
      s("ue", {
        t("React.useEffect(() => {"),
        t({ "", "  " }),
        i(0, "// effect logic"),
        t({ "", "  return () => {", "    // cleanup", "  }" }),
        t({ "", "}, []);" }),
      }),

      -- React Native StyleSheet
      s("ss", {
        t("const styles = StyleSheet.create({"),
        t({
          "",
          "  container: {",
          "    flex: 1,",
          '    justifyContent: "center",',
          '    alignItems: "center",',
          "  }",
          "});",
        }),
      }),

      -- React Native FlatList boilerplate
      s("fl", {
        t('import { FlatList, Text } from "react-native";'),
        t({ "", "", "const DATA = [" }),
        t({ "", "  { id: '1', title: 'Item 1' }," }),
        t({ "", "  { id: '2', title: 'Item 2' }," }),
        t({ "", "];", "", "" }),
        t("const "),
        f(pascal_filename, {}),
        t(": React.FC = () => {"),
        t({ "", "  return (" }),
        t({ "", "    <FlatList" }),
        t({ "", "      data={DATA}" }),
        t({ "", "      keyExtractor={(item) => item.id}" }),
        t({ "", "      renderItem={({ item }) => <Text>{item.title}</Text>}" }),
        t({ "", "    />" }),
        t({ "", "  );" }),
        t({ "", "};", "", "" }),
        t("export default "),
        f(pascal_filename, {}),
        t(";"),
      }),

      -- React Navigation Stack Screen
      s("rns", {
        t("import { createNativeStackNavigator } from '@react-navigation/native-stack';"),
        t({ "", "const Stack = createNativeStackNavigator();", "", "" }),
        t("const "),
        f(pascal_filename, {}),
        t(": React.FC = () => {"),
        t({ "", "  return (" }),
        t({ "", "    <Stack.Navigator>" }),
        t({ "", '      <Stack.Screen name="Home" component={Home} />' }),
        t({ "", "    </Stack.Navigator>" }),
        t({ "", "  );" }),
        t({ "", "};", "", "" }),
        t("export default "),
        f(pascal_filename, {}),
        t(";"),
      }),
    })

    -- loads vscode style snippets from installed plugins (e.g. friendly-snippets)
    require("luasnip.loaders.from_vscode").lazy_load()

    cmp.setup({
      completion = {
        completeopt = "menu,menuone,preview,noselect",
      },
      snippet = { -- configure how nvim-cmp interacts with snippet engine
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-k>"] = cmp.mapping.select_prev_item(), -- previous suggestion
        ["<C-j>"] = cmp.mapping.select_next_item(), -- next suggestion
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(), -- show completion suggestions
        ["<C-e>"] = cmp.mapping.abort(), -- close completion window
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
      }),

      -- sources for autocompletion
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" }, -- snippets
        { name = "buffer" }, -- text within current buffer
        { name = "path" }, -- file system paths
      }),

      -- configure lspkind for vs-code like pictograms in completion menu
      formatting = {
        format = lspkind.cmp_format({
          maxwidth = 50,
          ellipsis_char = "...",
        }),
      },
    })
  end,
}
