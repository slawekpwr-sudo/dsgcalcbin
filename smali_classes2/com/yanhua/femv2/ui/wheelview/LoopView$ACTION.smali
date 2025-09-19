.class public final enum Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;
.super Ljava/lang/Enum;
.source "LoopView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/wheelview/LoopView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ACTION"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

.field public static final enum CLICK:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

.field public static final enum DAGGLE:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

.field public static final enum FLING:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 29
    new-instance v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    const/4 v1, 0x0

    const-string v2, "CLICK"

    invoke-direct {v0, v2, v1}, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->CLICK:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    new-instance v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    const/4 v2, 0x1

    const-string v3, "FLING"

    invoke-direct {v0, v3, v2}, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->FLING:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    new-instance v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    const/4 v3, 0x2

    const-string v4, "DAGGLE"

    invoke-direct {v0, v4, v3}, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->DAGGLE:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    .line 27
    sget-object v4, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->CLICK:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    aput-object v4, v0, v1

    sget-object v1, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->FLING:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    aput-object v1, v0, v2

    sget-object v1, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->DAGGLE:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    aput-object v1, v0, v3

    sput-object v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->$VALUES:[Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;
    .locals 1

    .line 27
    const-class v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    return-object p0
.end method

.method public static values()[Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;
    .locals 1

    .line 27
    sget-object v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->$VALUES:[Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    invoke-virtual {v0}, [Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    return-object v0
.end method
