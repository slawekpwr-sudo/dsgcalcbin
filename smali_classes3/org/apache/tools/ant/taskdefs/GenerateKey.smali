.class public Lorg/apache/tools/ant/taskdefs/GenerateKey;
.super Lorg/apache/tools/ant/Task;
.source "GenerateKey.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;,
        Lorg/apache/tools/ant/taskdefs/GenerateKey$DnameParam;
    }
.end annotation


# instance fields
.field protected alias:Ljava/lang/String;

.field protected dname:Ljava/lang/String;

.field protected expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

.field protected keyalg:Ljava/lang/String;

.field protected keypass:Ljava/lang/String;

.field protected keysize:I

.field protected keystore:Ljava/lang/String;

.field protected sigalg:Ljava/lang/String;

.field protected storepass:Ljava/lang/String;

.field protected storetype:Ljava/lang/String;

.field protected validity:I

.field protected verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method


# virtual methods
.method public createDname()Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    if-nez v0, :cond_1

    .line 196
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->dname:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 200
    new-instance v0, Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    .line 201
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    return-object v0

    .line 197
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "It is not possible to specify dname  both as attribute and element."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 193
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "DName sub-element can only be specified once."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public execute()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 322
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->alias:Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 326
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storepass:Ljava/lang/String;

    if-eqz v0, :cond_d

    .line 330
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->dname:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 331
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "dname must be set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 334
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "-genkey "

    .line 336
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 338
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->verbose:Z

    if-eqz v1, :cond_2

    const-string v1, "-v "

    .line 339
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    const-string v1, "-alias \""

    .line 342
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 343
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->alias:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\" "

    .line 344
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 346
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->dname:Ljava/lang/String;

    const-string v3, "-dname \""

    if-eqz v2, :cond_3

    .line 347
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 348
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->dname:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 349
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 352
    :cond_3
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    if-eqz v2, :cond_4

    .line 353
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 354
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 355
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 358
    :cond_4
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keystore:Ljava/lang/String;

    if-eqz v2, :cond_5

    const-string v2, "-keystore \""

    .line 359
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 360
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keystore:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 361
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 364
    :cond_5
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storepass:Ljava/lang/String;

    if-eqz v2, :cond_6

    const-string v2, "-storepass \""

    .line 365
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 366
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storepass:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 367
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 370
    :cond_6
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storetype:Ljava/lang/String;

    if-eqz v2, :cond_7

    const-string v2, "-storetype \""

    .line 371
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 372
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storetype:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 373
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_7
    const-string v2, "-keypass \""

    .line 376
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 377
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keypass:Ljava/lang/String;

    if-eqz v2, :cond_8

    .line 378
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 380
    :cond_8
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storepass:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 382
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 384
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->sigalg:Ljava/lang/String;

    if-eqz v2, :cond_9

    const-string v2, "-sigalg \""

    .line 385
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 386
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->sigalg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 387
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 390
    :cond_9
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keyalg:Ljava/lang/String;

    if-eqz v2, :cond_a

    const-string v2, "-keyalg \""

    .line 391
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 392
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keyalg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 393
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 397
    :cond_a
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keysize:I

    if-lez v2, :cond_b

    const-string v2, "-keysize \""

    .line 398
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 399
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keysize:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 400
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 403
    :cond_b
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->validity:I

    if-lez v2, :cond_c

    const-string v2, "-validity \""

    .line 404
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 405
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->validity:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 406
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 409
    :cond_c
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Generating Key for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->alias:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/GenerateKey;->log(Ljava/lang/String;)V

    .line 410
    new-instance v1, Lorg/apache/tools/ant/taskdefs/ExecTask;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;-><init>(Lorg/apache/tools/ant/Task;)V

    const-string v2, "keytool"

    .line 411
    invoke-static {v2}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJdkExecutable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setExecutable(Ljava/lang/String;)V

    .line 412
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->createArg()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v2

    .line 413
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/apache/tools/ant/types/Commandline$Argument;->setLine(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 414
    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setFailonerror(Z)V

    .line 415
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/GenerateKey;->getTaskName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setTaskName(Ljava/lang/String;)V

    .line 416
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->execute()V

    return-void

    .line 327
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "storepass attribute must be set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 323
    :cond_e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "alias attribute must be set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setAlias(Ljava/lang/String;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->alias:Ljava/lang/String;

    return-void
.end method

.method public setDname(Ljava/lang/String;)V
    .locals 1

    .line 210
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->expandedDname:Lorg/apache/tools/ant/taskdefs/GenerateKey$DistinguishedName;

    if-nez v0, :cond_0

    .line 214
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->dname:Ljava/lang/String;

    return-void

    .line 211
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "It is not possible to specify dname  both as attribute and element."

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setKeyalg(Ljava/lang/String;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keyalg:Ljava/lang/String;

    return-void
.end method

.method public setKeypass(Ljava/lang/String;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keypass:Ljava/lang/String;

    return-void
.end method

.method public setKeysize(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 288
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keysize:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 290
    :catch_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "KeySize attribute should be a integer"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setKeystore(Ljava/lang/String;)V
    .locals 0

    .line 232
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->keystore:Ljava/lang/String;

    return-void
.end method

.method public setSigalg(Ljava/lang/String;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->sigalg:Ljava/lang/String;

    return-void
.end method

.method public setStorepass(Ljava/lang/String;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storepass:Ljava/lang/String;

    return-void
.end method

.method public setStoretype(Ljava/lang/String;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->storetype:Ljava/lang/String;

    return-void
.end method

.method public setValidity(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 302
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->validity:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 304
    :catch_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Validity attribute should be a integer"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 313
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/GenerateKey;->verbose:Z

    return-void
.end method
