.class public abstract Lcom/yanhua/action_sheet/MenuItemOnClickListener;
.super Ljava/lang/Object;
.source "MenuItemOnClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private bottomMenuFragment:Lcom/yanhua/action_sheet/ActionSheet;

.field private menuItem:Lcom/yanhua/action_sheet/MenuItem;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "MenuItemOnClickListener"

    .line 13
    iput-object v0, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBottomMenuFragment()Lcom/yanhua/action_sheet/ActionSheet;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->bottomMenuFragment:Lcom/yanhua/action_sheet/ActionSheet;

    return-object v0
.end method

.method public getMenuItem()Lcom/yanhua/action_sheet/MenuItem;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->menuItem:Lcom/yanhua/action_sheet/MenuItem;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v0, "MenuItemOnClickListener"

    const-string v1, "onClick: "

    .line 37
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->bottomMenuFragment:Lcom/yanhua/action_sheet/ActionSheet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/action_sheet/ActionSheet;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->bottomMenuFragment:Lcom/yanhua/action_sheet/ActionSheet;

    invoke-virtual {v0}, Lcom/yanhua/action_sheet/ActionSheet;->dismiss()V

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->menuItem:Lcom/yanhua/action_sheet/MenuItem;

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->onClickMenuItem(Landroid/view/View;Lcom/yanhua/action_sheet/MenuItem;)V

    return-void
.end method

.method public abstract onClickMenuItem(Landroid/view/View;Lcom/yanhua/action_sheet/MenuItem;)V
.end method

.method public setBottomMenuFragment(Lcom/yanhua/action_sheet/ActionSheet;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->bottomMenuFragment:Lcom/yanhua/action_sheet/ActionSheet;

    return-void
.end method

.method public setMenuItem(Lcom/yanhua/action_sheet/MenuItem;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->menuItem:Lcom/yanhua/action_sheet/MenuItem;

    return-void
.end method
