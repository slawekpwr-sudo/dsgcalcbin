.class public final enum Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;
.super Ljava/lang/Enum;
.source "RongConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401c
    name = "LoadMessageDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

.field public static final enum DOWN:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

.field public static final enum UP:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 2775
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    const/4 v1, 0x0

    const-string v2, "DOWN"

    invoke-direct {v0, v2, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->DOWN:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    .line 2776
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    const/4 v2, 0x1

    const-string v3, "UP"

    invoke-direct {v0, v3, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->UP:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    .line 2774
    sget-object v3, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->DOWN:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    aput-object v3, v0, v1

    sget-object v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->UP:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    aput-object v1, v0, v2

    sput-object v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->$VALUES:[Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2778
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;
    .locals 1

    .line 2774
    const-class v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    return-object p0
.end method

.method public static values()[Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;
    .locals 1

    .line 2774
    sget-object v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->$VALUES:[Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    invoke-virtual {v0}, [Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    return-object v0
.end method
