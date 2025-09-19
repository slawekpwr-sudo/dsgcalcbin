.class public Lcom/yanhua/femv2/model/tech/LoginInfo;
.super Lcom/yanhua/femv2/model/tech/BasicInfo;
.source "LoginInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final ROLE_ADMIN:I = 0x0

.field public static final ROLE_SALESMAN:I = 0x2

.field public static final ROLE_TECHNIC:I = 0x3

.field public static final ROLE_USER:I = 0x1


# instance fields
.field private role:I

.field private rongToken:Ljava/lang/String;

.field private token:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/BasicInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 24
    iput p4, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->role:I

    .line 25
    iput-object p5, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->token:Ljava/lang/String;

    .line 26
    iput-object p6, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->rongToken:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getRole()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->role:I

    return v0
.end method

.method public getRongToken()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->rongToken:Ljava/lang/String;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->token:Ljava/lang/String;

    return-object v0
.end method

.method public isAdmin()Z
    .locals 1

    .line 54
    iget v0, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->role:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSalesment()Z
    .locals 2

    .line 62
    iget v0, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->role:I

    const/4 v1, 0x2

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isTechnic()Z
    .locals 2

    .line 66
    iget v0, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->role:I

    const/4 v1, 0x3

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isUser()Z
    .locals 2

    .line 58
    iget v0, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->role:I

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isUser(I)Z
    .locals 1

    const/4 v0, 0x1

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setRole(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->role:I

    return-void
.end method

.method public setRongToken(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->rongToken:Ljava/lang/String;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/LoginInfo;->token:Ljava/lang/String;

    return-void
.end method
