/**
 * Copyright 2024 Primeton Information Technologies, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package obs4cj. services.model

public class Rule {
    protected var id = ""

    protected var tagSet = Option<TagSet>.None

    protected var prefix = ""

    protected var enabled = false

    protected var expiration = Option<Expiration>.None

    protected var noncurrentVersionExpiration = Option<NoncurrentVersionExpiration>.None

    protected var transitions = Option<ArrayList<Transition>>.None

    protected var noncurrentVersionTransitions = Option<ArrayList<NoncurrentVersionTransition>>.None

    public func getAbortIncompleteMultipartUpload() {
        if (abortIncompleteMultipartUpload.isNone()) {
            abortIncompleteMultipartUpload = AbortIncompleteMultipartUpload()
        }
        return abortIncompleteMultipartUpload
    }

    public func setAbortIncompleteMultipartUpload(abortIncompleteMultipartUpload: AbortIncompleteMultipartUpload) {
        this.abortIncompleteMultipartUpload = abortIncompleteMultipartUpload
    }

    protected var abortIncompleteMultipartUpload = Option<AbortIncompleteMultipartUpload>.None
    /**
         * No-argument constructor
         */
    public init() {
    }

    /**
         * @param id
         *            Rule ID
         * @param prefix
         *            Object name prefix identifying one or more objects to
         *            which the rule applies
         * @param enabled
         *            Identifier that specifies whether the rule is enabled
         */
    public init(id: String, prefix: String, enabled: Bool) {
        this.id = id
        this.prefix = prefix
        this.enabled = enabled
    }

    /**
         * @param id
         *            Rule ID
         * @param prefix
         *            Object name prefix identifying one or more objects to
         *            which the rule applies
         * @param enabled
         *            Identifier that specifies whether the rule is enabled
         */
    public init(id: String, prefix: String, tagset: TagSet, enabled: Bool) {
        this.id = id
        this.tagSet = tagset
        this.prefix = prefix
        this.enabled = enabled
    }

    /**
         * Expiration time of objects
         *
         * @return Instance of expiration time configuration
         */
    public func newExpiration() {
        this.expiration = Expiration()
        return this.expiration
    }

    /**
         * Create the expiration time of a noncurrent object version.
         *
         * @return Expiration time of a noncurrent object version
         */
    public func newNoncurrentVersionExpiration() {
        this.noncurrentVersionExpiration = NoncurrentVersionExpiration()
        return this.noncurrentVersionExpiration
    }

    /**
         * Create an object transition policy.
         *
         * @return Object transition policy
         */
    public func newTransition() {
        if (this.transitions.isNone()) {
            this.transitions = ArrayList<Transition>()
        }
        var t: Transition = Transition()
        this.transitions.getOrThrow().append(t)
        return t
    }

    /**
         * Create the transition policy for noncurrent versions.
         *
         * @return Transition policy for noncurrent versions
         */
    public func newNoncurrentVersionTransition() {
        if (this.noncurrentVersionTransitions.isNone()) {
            this.noncurrentVersionTransitions = ArrayList<NoncurrentVersionTransition>()
        }
        var nt: NoncurrentVersionTransition = NoncurrentVersionTransition()
        this.noncurrentVersionTransitions.getOrThrow().append(nt)
        return nt
    }

    /**
         * Obtain the rule ID.
         *
         * @return Rule ID
         */
    public func getId() {
        return id
    }

    /**
         * Set the rule ID.
         *
         * @param id
         *            Rule ID
         */
    public func setId(id: String) {
        this.id = id
    }

    /**
         * Obtain the rule tagSet.
         *
         * @return Rule tagSet
         */
    public func getTagSet() {
        return this.tagSet
    }

    /**
         * Set the rule tagSet.
         *
         * @param tagSet
         *            Rule tagSet
         */
    public func setTagSet(tagSet: TagSet) {
        this.tagSet = tagSet
    }

    /**
         * Obtain the object name prefix used to identify one or more objects to
         * which the rule applies.
         *
         * @return Object name prefix
         */
    public func getPrefix() {
        return prefix
    }

    /**
         * Set the object name used to identify one or more objects to which the
         * rule applies.
         *
         * @param prefix
         *            Object name prefix
         */
    public func setPrefix(prefix: String) {
        this.prefix = prefix
    }

    /**
         * Identify whether the rule is enabled.
         *
         * @return Identifier that specifies whether the rule is enabled
         */
    public func getEnabled() {
        return enabled
    }

    /**
         * Specify whether to enable the rule.
         *
         * @param enabled
         *            Identifier that specifies whether the rule is enabled
         */
    public func setEnabled(enabled: Bool) {
        this.enabled = enabled
    }

    /**
         * Obtain the expiration time of an object.
         *
         * @return Expiration time of the object
         */
    public func getExpiration() {
        return expiration
    }

    /**
         * Set the expiration time of an object.
         *
         * @param expiration
         *            Expiration time of an object
         */
    public func setExpiration(expiration: Expiration) {
        this.expiration = expiration
    }

    /**
         * Obtain the expiration time of a noncurrent object version.
         *
         * @return Expiration time of a noncurrent object version
         */
    public func getNoncurrentVersionExpiration() {
        return noncurrentVersionExpiration
    }

    /**
         * Set the expiration time of a noncurrent object version.
         *
         * @param noncurrentVersionExpiration
         *            Expiration time of a noncurrent object version
         */
    public func setNoncurrentVersionExpiration(noncurrentVersionExpiration: NoncurrentVersionExpiration) {
        this.noncurrentVersionExpiration = noncurrentVersionExpiration
    }

    /**
         * Obtain the transition policy of an object.
         *
         * @return Object transition policy
         */
    public func getTransitions() {
        if (this.transitions.isNone()) {
            this.transitions = ArrayList<Transition>()
        }
        return transitions
    }

    /**
         * Set the object transition policy.
         *
         * @param transitions
         *            Object transition policy
         */
    public func setTransitions(transitions: ArrayList<Transition>) {
        this.transitions = transitions
    }

    /**
         * Obtain the transition policy of noncurrent versions.
         *
         * @return Transition policy for noncurrent versions
         */
    public func getNoncurrentVersionTransitions() {
        if (this.noncurrentVersionTransitions.isNone()) {
            this.noncurrentVersionTransitions = ArrayList<NoncurrentVersionTransition>()
        }
        return noncurrentVersionTransitions
    }

    /**
         * Set the transition policy for noncurrent versions.
         *
         * @param noncurrentVersionTransitions
         *            Transition policy for noncurrent versions
         */
    public func setNoncurrentVersionTransitions(noncurrentVersionTransitions: ArrayList<NoncurrentVersionTransition>) {
        this.noncurrentVersionTransitions = noncurrentVersionTransitions
    }
}
