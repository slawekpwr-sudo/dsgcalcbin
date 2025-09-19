.class public Lio/rong/imlib/model/CSEvaluateItem;
.super Ljava/lang/Object;
.source "CSEvaluateItem.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/imlib/model/CSEvaluateItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private companyId:Ljava/lang/String;

.field private configId:Ljava/lang/String;

.field private createTime:J

.field private groupId:Ljava/lang/String;

.field private groupName:Ljava/lang/String;

.field private inputLanguage:Ljava/lang/String;

.field private isInputMust:Z

.field private isQuestionFlag:Z

.field private isTagMust:Z

.field private labelId:Ljava/lang/String;

.field private labelNameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private operateType:I

.field private score:I

.field private scoreExplain:Ljava/lang/String;

.field private settingMode:I

.field private updateTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 207
    new-instance v0, Lio/rong/imlib/model/CSEvaluateItem$1;

    invoke-direct {v0}, Lio/rong/imlib/model/CSEvaluateItem$1;-><init>()V

    sput-object v0, Lio/rong/imlib/model/CSEvaluateItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelNameList:Ljava/util/List;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelNameList:Ljava/util/List;

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->configId:Ljava/lang/String;

    .line 190
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->companyId:Ljava/lang/String;

    .line 191
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupId:Ljava/lang/String;

    .line 192
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupName:Ljava/lang/String;

    .line 193
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelId:Ljava/lang/String;

    .line 194
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelNameList:Ljava/util/List;

    .line 195
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->isQuestionFlag:Z

    .line 196
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->score:I

    .line 197
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->scoreExplain:Ljava/lang/String;

    .line 198
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->isTagMust:Z

    .line 199
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    iput-boolean v1, p0, Lio/rong/imlib/model/CSEvaluateItem;->isInputMust:Z

    .line 200
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->inputLanguage:Ljava/lang/String;

    .line 201
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->createTime:J

    .line 202
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->settingMode:I

    .line 203
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->updateTime:J

    .line 204
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->operateType:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCompanyId()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->companyId:Ljava/lang/String;

    return-object v0
.end method

.method public getConfigId()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->configId:Ljava/lang/String;

    return-object v0
.end method

.method public getCreateTime()J
    .locals 2

    .line 133
    iget-wide v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->createTime:J

    return-wide v0
.end method

.method public getGroupId()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupId:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupName()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupName:Ljava/lang/String;

    return-object v0
.end method

.method public getInputLanguage()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->inputLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getInputMust()Z
    .locals 1

    .line 117
    iget-boolean v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->isInputMust:Z

    return v0
.end method

.method public getLabelId()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelId:Ljava/lang/String;

    return-object v0
.end method

.method public getLabelNameList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelNameList:Ljava/util/List;

    return-object v0
.end method

.method public getOperateType()I
    .locals 1

    .line 157
    iget v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->operateType:I

    return v0
.end method

.method public getQuestionFlag()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->isQuestionFlag:Z

    return v0
.end method

.method public getScore()I
    .locals 1

    .line 93
    iget v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->score:I

    return v0
.end method

.method public getScoreExplain()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->scoreExplain:Ljava/lang/String;

    return-object v0
.end method

.method public getSettingMode()I
    .locals 1

    .line 141
    iget v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->settingMode:I

    return v0
.end method

.method public getTagMust()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->isTagMust:Z

    return v0
.end method

.method public getUpdateTime()J
    .locals 2

    .line 149
    iget-wide v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->updateTime:J

    return-wide v0
.end method

.method public setCompanyId(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->companyId:Ljava/lang/String;

    return-void
.end method

.method public setConfigId(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->configId:Ljava/lang/String;

    return-void
.end method

.method public setCreateTime(J)V
    .locals 0

    .line 129
    iput-wide p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->createTime:J

    return-void
.end method

.method public setGroupId(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupId:Ljava/lang/String;

    return-void
.end method

.method public setGroupName(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupName:Ljava/lang/String;

    return-void
.end method

.method public setInputLanguage(Ljava/lang/String;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->inputLanguage:Ljava/lang/String;

    return-void
.end method

.method public setInputMust(Z)V
    .locals 0

    .line 113
    iput-boolean p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->isInputMust:Z

    return-void
.end method

.method public setLabelId(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelId:Ljava/lang/String;

    return-void
.end method

.method public setLabelNameList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelNameList:Ljava/util/List;

    return-void
.end method

.method public setOperateType(I)V
    .locals 0

    .line 153
    iput p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->operateType:I

    return-void
.end method

.method public setQuestionFlag(Z)V
    .locals 0

    .line 81
    iput-boolean p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->isQuestionFlag:Z

    return-void
.end method

.method public setScore(I)V
    .locals 0

    .line 89
    iput p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->score:I

    return-void
.end method

.method public setScoreExplain(Ljava/lang/String;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->scoreExplain:Ljava/lang/String;

    return-void
.end method

.method public setSettingMode(I)V
    .locals 0

    .line 137
    iput p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->settingMode:I

    return-void
.end method

.method public setTagMust(Z)V
    .locals 0

    .line 105
    iput-boolean p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->isTagMust:Z

    return-void
.end method

.method public setUpdateTime(J)V
    .locals 0

    .line 145
    iput-wide p1, p0, Lio/rong/imlib/model/CSEvaluateItem;->updateTime:J

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 167
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->configId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 168
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->companyId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 169
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 170
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->groupName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 171
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 172
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->labelNameList:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 173
    iget-boolean p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->isQuestionFlag:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 174
    iget p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->score:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 175
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->scoreExplain:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 176
    iget-boolean p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->isTagMust:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 177
    iget-boolean p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->isInputMust:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 178
    iget-object p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->inputLanguage:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 179
    iget-wide v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->createTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 180
    iget p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->settingMode:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 181
    iget-wide v0, p0, Lio/rong/imlib/model/CSEvaluateItem;->updateTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 182
    iget p2, p0, Lio/rong/imlib/model/CSEvaluateItem;->operateType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
