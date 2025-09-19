.class public Lio/rong/imlib/model/MentionedInfo;
.super Ljava/lang/Object;
.source "MentionedInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/model/MentionedInfo$MentionedType;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/imlib/model/MentionedInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mentionedContent:Ljava/lang/String;

.field private type:Lio/rong/imlib/model/MentionedInfo$MentionedType;

.field private userIdList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 84
    new-instance v0, Lio/rong/imlib/model/MentionedInfo$1;

    invoke-direct {v0}, Lio/rong/imlib/model/MentionedInfo$1;-><init>()V

    sput-object v0, Lio/rong/imlib/model/MentionedInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/rong/imlib/model/MentionedInfo$MentionedType;->valueOf(I)Lio/rong/imlib/model/MentionedInfo$MentionedType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/rong/imlib/model/MentionedInfo;->setType(Lio/rong/imlib/model/MentionedInfo$MentionedType;)V

    .line 31
    const-class v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lio/rong/common/ParcelUtils;->readListFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/rong/imlib/model/MentionedInfo;->setMentionedUserIdList(Ljava/util/List;)V

    .line 32
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/imlib/model/MentionedInfo;->setMentionedContent(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lio/rong/imlib/model/MentionedInfo$MentionedType;Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/model/MentionedInfo$MentionedType;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 36
    sget-object v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->ALL:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/MentionedInfo$MentionedType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p2, 0x0

    .line 37
    iput-object p2, p0, Lio/rong/imlib/model/MentionedInfo;->userIdList:Ljava/util/List;

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    .line 38
    sget-object v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->PART:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/MentionedInfo$MentionedType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_1

    .line 39
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 41
    iput-object p2, p0, Lio/rong/imlib/model/MentionedInfo;->userIdList:Ljava/util/List;

    goto :goto_0

    .line 40
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "When mentioned parts of the group members, userIdList can\'t be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 44
    :cond_2
    :goto_0
    iput-object p1, p0, Lio/rong/imlib/model/MentionedInfo;->type:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    .line 45
    iput-object p3, p0, Lio/rong/imlib/model/MentionedInfo;->mentionedContent:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getMentionedContent()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lio/rong/imlib/model/MentionedInfo;->mentionedContent:Ljava/lang/String;

    return-object v0
.end method

.method public getMentionedUserIdList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lio/rong/imlib/model/MentionedInfo;->userIdList:Ljava/util/List;

    return-object v0
.end method

.method public getType()Lio/rong/imlib/model/MentionedInfo$MentionedType;
    .locals 1

    .line 61
    iget-object v0, p0, Lio/rong/imlib/model/MentionedInfo;->type:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    return-object v0
.end method

.method public setMentionedContent(Ljava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lio/rong/imlib/model/MentionedInfo;->mentionedContent:Ljava/lang/String;

    return-void
.end method

.method public setMentionedUserIdList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lio/rong/imlib/model/MentionedInfo;->userIdList:Ljava/util/List;

    return-void
.end method

.method public setType(Lio/rong/imlib/model/MentionedInfo$MentionedType;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lio/rong/imlib/model/MentionedInfo;->type:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lio/rong/imlib/model/MentionedInfo;->getType()Lio/rong/imlib/model/MentionedInfo$MentionedType;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/model/MentionedInfo$MentionedType;->getValue()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 56
    invoke-virtual {p0}, Lio/rong/imlib/model/MentionedInfo;->getMentionedUserIdList()Ljava/util/List;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/util/List;)V

    .line 57
    invoke-virtual {p0}, Lio/rong/imlib/model/MentionedInfo;->getMentionedContent()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
