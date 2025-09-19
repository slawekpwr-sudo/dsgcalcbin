.class public Lcom/yanhua/action_sheet/MenuItem;
.super Ljava/lang/Object;
.source "MenuItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;
    }
.end annotation


# instance fields
.field private item_name:Ljava/lang/String;

.field private menuItemOnClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;

.field private style:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

.field private text:Ljava/lang/String;

.field private textColor:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;Lcom/yanhua/action_sheet/MenuItemOnClickListener;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItem;->item_name:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Lcom/yanhua/action_sheet/MenuItem;->text:Ljava/lang/String;

    .line 26
    iput-object p3, p0, Lcom/yanhua/action_sheet/MenuItem;->style:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    .line 27
    iput-object p4, p0, Lcom/yanhua/action_sheet/MenuItem;->menuItemOnClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    return-void
.end method


# virtual methods
.method public getItem_name()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItem;->item_name:Ljava/lang/String;

    return-object v0
.end method

.method public getMenuItemOnClickListener()Lcom/yanhua/action_sheet/MenuItemOnClickListener;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItem;->menuItemOnClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    return-object v0
.end method

.method public getStyle()Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItem;->style:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItem;->text:Ljava/lang/String;

    return-object v0
.end method

.method public getTextColor()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/yanhua/action_sheet/MenuItem;->textColor:I

    return v0
.end method

.method public setItem_name(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItem;->item_name:Ljava/lang/String;

    return-void
.end method

.method public setMenuItemOnClickListener(Lcom/yanhua/action_sheet/MenuItemOnClickListener;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItem;->menuItemOnClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    return-void
.end method

.method public setStyle(Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItem;->style:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItem;->text:Ljava/lang/String;

    return-void
.end method

.method public setTextColor(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/yanhua/action_sheet/MenuItem;->textColor:I

    return-void
.end method
