.class public final enum Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;
.super Ljava/lang/Enum;
.source "ConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/fragment/ConversationFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401c
    name = "LoadMessageDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

.field public static final enum DOWN:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

.field public static final enum UP:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 2276
    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    const/4 v1, 0x0

    const-string v2, "DOWN"

    invoke-direct {v0, v2, v1}, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->DOWN:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    const/4 v2, 0x1

    const-string v3, "UP"

    invoke-direct {v0, v3, v2}, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->UP:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    .line 2275
    sget-object v3, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->DOWN:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->UP:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->$VALUES:[Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2275
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;
    .locals 1

    .line 2275
    const-class v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;
    .locals 1

    .line 2275
    sget-object v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->$VALUES:[Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    invoke-virtual {v0}, [Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    return-object v0
.end method
