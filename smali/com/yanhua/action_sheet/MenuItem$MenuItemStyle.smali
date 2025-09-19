.class public final enum Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;
.super Ljava/lang/Enum;
.source "MenuItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/action_sheet/MenuItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MenuItemStyle"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

.field public static final enum COMMON:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

.field public static final enum STRESS:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 78
    new-instance v0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    const/4 v1, 0x0

    const-string v2, "COMMON"

    invoke-direct {v0, v2, v1}, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->COMMON:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    new-instance v0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    const/4 v2, 0x1

    const-string v3, "STRESS"

    invoke-direct {v0, v3, v2}, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->STRESS:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    .line 77
    sget-object v3, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->COMMON:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    aput-object v3, v0, v1

    sget-object v1, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->STRESS:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    aput-object v1, v0, v2

    sput-object v0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->$VALUES:[Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;
    .locals 1

    .line 77
    const-class v0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    return-object p0
.end method

.method public static values()[Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;
    .locals 1

    .line 77
    sget-object v0, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->$VALUES:[Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    invoke-virtual {v0}, [Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    return-object v0
.end method
