.class public final enum Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;
.super Ljava/lang/Enum;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DiscussionInviteStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

.field public static final enum CLOSED:Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

.field public static final enum OPENED:Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 7617
    new-instance v0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "CLOSED"

    invoke-direct {v0, v3, v2, v1}, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->CLOSED:Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    .line 7622
    new-instance v0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    const-string v3, "OPENED"

    invoke-direct {v0, v3, v1, v2}, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->OPENED:Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    .line 7613
    sget-object v3, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->CLOSED:Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    aput-object v3, v0, v2

    sget-object v2, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->OPENED:Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    aput-object v2, v0, v1

    sput-object v0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->$VALUES:[Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 7631
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 7624
    iput p1, p0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->value:I

    .line 7632
    iput p3, p0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->value:I

    return-void
.end method

.method public static setValue(I)Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;
    .locals 5

    .line 7651
    invoke-static {}, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->values()[Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 7652
    invoke-virtual {v3}, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 7656
    :cond_1
    sget-object p0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->OPENED:Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;
    .locals 1

    .line 7613
    const-class v0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;
    .locals 1

    .line 7613
    sget-object v0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->$VALUES:[Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    invoke-virtual {v0}, [Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 7641
    iget v0, p0, Lio/rong/imlib/RongIMClient$DiscussionInviteStatus;->value:I

    return v0
.end method
